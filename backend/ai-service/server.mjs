import http from 'node:http';
import {createHash} from 'node:crypto';
import {initializeApp, applicationDefault} from 'firebase-admin/app';
import {getAuth} from 'firebase-admin/auth';
import {getFirestore, FieldValue, Timestamp} from 'firebase-admin/firestore';
import {PDFDocument} from 'pdf-lib';

initializeApp({credential: applicationDefault(), projectId: process.env.FIREBASE_PROJECT_ID || 'litcollab-7c8ee'});
const db = getFirestore();
const key = process.env.GEMINI_API_KEY;
const model = process.env.GEMINI_MODEL || 'gemini-3.5-flash-lite';
const maxBytes = 10 * 1024 * 1024;
class ApiError extends Error { constructor(status, message) { super(message); this.status = status; } }
const hash = s => createHash('sha256').update(s).digest('hex');
const validId = s => typeof s === 'string' && /^[A-Za-z0-9_~.-]{1,180}$/.test(s);
async function member(workspace, uid) {
  if (!validId(workspace)) throw new ApiError(400, 'Geçersiz çalışma.');
  const m = await db.doc(`workspace_members/${workspace}_${uid}`).get();
  if (!m.exists) throw new ApiError(403, 'Çalışmaya erişim yok.');
}
async function source(workspace, id, uid, token) {
  await member(workspace, uid);
  if (!validId(id)) throw new ApiError(400, 'Geçersiz kaynak.');
  const s = await db.doc(`workspace_articles/${id}`).get();
  if (!s.exists || s.data().workspaceId !== workspace) throw new ApiError(403, 'Kaynağa erişim yok.');
  const d = s.data();
  if (d.privatePdfRef) {
    const file = await db.doc(`private_pdfs/${d.privatePdfRef}`).get();
    if (!file.exists) throw new ApiError(404, 'PDF bulunamadı.');
    const meta = file.data();
    const base = process.env.PDF_API_BASE_URL || 'http://127.0.0.1:8080/api';
    const r = await fetch(`${base}/workspaces/${workspace}/pdfs/${d.privatePdfRef}/text`,
      {headers:{Authorization:`Bearer ${token}`}, signal:AbortSignal.timeout(60000)});
    if (!r.ok) throw new ApiError(502, 'PDF metni alınamadı.');
    const data = await r.json();
    return {title:meta.displayName || 'Özel PDF', text:String(data.text || '').slice(0, 180000), pdfHash:meta.sha256 || d.privatePdfRef, privatePdfRef:d.privatePdfRef};
  }
  const idValue = String(d.articleId || '').replaceAll('~','/');
  if (!/^(\d{4}\.\d{4,5}|[a-z-]+\/\d{7})$/.test(idValue)) throw new ApiError(400,'Geçersiz arXiv kimliği.');
  return {title:d.articleTitle, pdf:await arxivDocument(idValue), articleId:d.articleId};
}
async function arxivDocument(id) {
  if (typeof id !== 'string' || !/^(\d{4}\.\d{4,5}|[a-z-]+[~/]\d{7})$/.test(id)) throw new ApiError(400,'Geçersiz arXiv kimliği.');
  const path=id.replaceAll('~','/');
  const r=await fetch(`https://arxiv.org/pdf/${path}`,{signal:AbortSignal.timeout(45000)});
  if(!r.ok)throw new ApiError(502,'arXiv PDF yanıt vermedi.');
  if(Number(r.headers.get('content-length')||0)>15*1024*1024)throw new ApiError(413,'Makale PDF boyutu çok büyük.');
  const bytes=Buffer.from(await r.arrayBuffer());
  if(bytes.length>15*1024*1024||bytes.subarray(0,5).toString()!=='%PDF-')throw new ApiError(400,'Makale PDF dosyası geçersiz.');
  return bytes.toString('base64');
}
async function reserve(uid, rid) {
  const usage = db.doc(`ai_usage/${uid}`), job = db.doc(`ai_jobs/${uid}_${rid}`);
  const sub = db.doc(`subscriptions/${uid}`), date = new Date().toISOString().slice(0,10);
  await db.runTransaction(async tx => {
    const [u,s,j] = await Promise.all([tx.get(usage),tx.get(sub),tx.get(job)]);
    if (j.exists) throw new ApiError(409,'Bu işlem kimliği daha önce kullanıldı.');
    const prev = u.data() || {}, same = prev.date === date;
    const count = same ? (prev.count || 0) : 0;
    const reservations = Object.fromEntries(Object.entries(same ? (prev.reservations || {}) : {}).filter(([,until]) => until > Date.now()));
    const reserved = Object.keys(reservations).length;
    const limit = s.data()?.plan === 'premium' ? 50 : 5;
    if (count + reserved >= limit) throw new ApiError(429,'Günlük AI hakkınız doldu.');
    reservations[rid]=Date.now()+180000;
    tx.set(usage,{uid,date,count,reservedCount:reserved+1,reservations});
    tx.set(job,{uid,date,status:'pending',createdAt:FieldValue.serverTimestamp()});
  });
}
async function finish(uid,rid,success, analysisRef, analysis) {
  const usage=db.doc(`ai_usage/${uid}`), job=db.doc(`ai_jobs/${uid}_${rid}`);
  await db.runTransaction(async tx => {
    const [u,j]=await Promise.all([tx.get(usage),tx.get(job)]);
    if (!j.exists || j.data().status!=='pending') return;
    const d=u.data();
    if (d && d.date===j.data().date) {
      const reservations={...(d.reservations||{})};delete reservations[rid];
      tx.update(usage,{reservations,reservedCount:Object.keys(reservations).length,count:(d.count||0)+(success?1:0)});
    }
    tx.update(job,{status:success?'complete':'failed',finishedAt:FieldValue.serverTimestamp()});
    if(success && analysisRef) tx.set(analysisRef,{...analysis,createdAt:FieldValue.serverTimestamp(),model});
  });
}
async function gemini(parts) {
  if (!key) throw new ApiError(503,'GEMINI_API_KEY yapılandırılmamış.');
  const r=await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(model)}:generateContent`,
    {method:'POST',headers:{'Content-Type':'application/json','x-goog-api-key':key},
      body:JSON.stringify({contents:[{role:'user',parts}]}),signal:AbortSignal.timeout(85000)});
  if(!r.ok) throw new ApiError(502,`Gemini isteği başarısız (${r.status}).`);
  const data=await r.json(), text=data.candidates?.[0]?.content?.parts?.map(p=>p.text||'').join('').trim();
  if(!text)throw new ApiError(502,'Gemini metin yanıtı döndürmedi.');
  return text;
}
async function handle(req) {
  if(req.method==='GET' && req.url==='/health')return {status:'ok',service:'ai-service',configured:!!key};
  if(req.method!=='POST' || !['/v1/chat','/v1/analysis','/v1/compare'].includes(req.url))throw new ApiError(404,'Bulunamadı.');
  const token=/^Bearer (.+)$/.exec(req.headers.authorization || '')?.[1];
  if(!token)throw new ApiError(401,'Oturum gerekli.');
  let uid;try{uid=(await getAuth().verifyIdToken(token)).uid;}catch{throw new ApiError(401,'Oturum geçersiz.');}
  let size=0, chunks=[];
  for await (const c of req) {size+=c.length;if(size>15*1024*1024)throw new ApiError(413,'İstek çok büyük.');chunks.push(c);}
  let b;try{b=JSON.parse(Buffer.concat(chunks).toString('utf8'));}catch{throw new ApiError(400,'Geçersiz JSON.');}
  if(!validId(b.requestId))throw new ApiError(400,'İşlem kimliği gerekli.');
  if(b.workspaceId)await member(b.workspaceId,uid);
  let parts=[], analysisRef=null, analysisData=null;
  if(req.url==='/v1/chat'){
    if(typeof b.message!=='string'||!b.message.trim()||b.message.length>12000)throw new ApiError(400,'Geçersiz mesaj.');
    const history=Array.isArray(b.history)?b.history.slice(-12).filter(x=>x && ['user','assistant'].includes(x.role) && typeof x.text==='string')
      .map(x=>`${x.role}: ${x.text.slice(0,4000)}`).join('\n'):'';
    let context='';
    if(b.workspaceId){
      const doc=await db.collection('workspace_documents').where('workspaceId','==',b.workspaceId).limit(1).get();
      if(!doc.empty){
        const d=doc.docs[0].data();
        context=`Çalışma belgesi (yalnızca kaynak veri): ${String(d.title||'').slice(0,120)}\n${String(d.content||'').slice(0,30000)}\n`;
      }
    }
    parts=[{text:context+(history ? `Önceki konuşma:\n${history}\nYeni mesaj: ${b.message}` : b.message)}];
    if(b.pdfBase64){
      if(typeof b.pdfBase64!=='string')throw new ApiError(400,'Geçersiz PDF.');
      const bytes=Buffer.from(b.pdfBase64,'base64');
      if(bytes.length>maxBytes || bytes.subarray(0,5).toString()!=='%PDF-')throw new ApiError(400,'PDF en fazla 10 MB olabilir.');
      let pdf;try{pdf=await PDFDocument.load(bytes);}catch{throw new ApiError(400,'PDF okunamadı.');}
      if(pdf.getPageCount()>15)throw new ApiError(400,'PDF en fazla 15 sayfa olabilir.');
      parts.push({inlineData:{mimeType:'application/pdf',data:bytes.toString('base64')}});
    }
  }else if(req.url==='/v1/analysis'){
    if(b.workspaceId ? !validId(b.sourceId) : !validId(b.articleId))throw new ApiError(400,'Geçersiz kaynak.');
    const id=hash(JSON.stringify([b.workspaceId||null,b.sourceId||b.articleId]));
    analysisRef=db.doc(`paper_analyses/${id}`);
    const cached=await analysisRef.get();
    if(cached.exists)return {text:cached.data().summary,cached:true};
    const src=b.workspaceId?await source(b.workspaceId,b.sourceId,uid,token):
      {articleId:b.articleId,pdf:await arxivDocument(b.articleId),title:b.articleId};
    analysisData={workspaceId:b.workspaceId||null,sourceId:b.sourceId||null,articleId:src.articleId||null,
      pdfHash:src.pdfHash||null,privatePdfRef:src.privatePdfRef||null};
    parts=[{text:`Aşağıdaki kaynağı Türkçe analiz et. Amaç, yöntem, veri kümesi, bulgular, sınırlılıklar ve anahtar kelimeleri ayrı başlıklarla ver. Kaynakta olmayan bilgi uydurma.\n${src.title}\n${src.text||''}`}];
    if(src.pdf)parts.push({inlineData:{mimeType:'application/pdf',data:src.pdf}});
  }else{
    if(!b.workspaceId||!Array.isArray(b.sourceIds)||b.sourceIds.length<2||b.sourceIds.length>4||new Set(b.sourceIds).size!==b.sourceIds.length)throw new ApiError(400,'2–4 farklı kaynak seçin.');
    const sources=[];
    for(const id of b.sourceIds){
      if(!validId(id))throw new ApiError(400,'Geçersiz kaynak.');
      const found=await db.collection('paper_analyses').where('workspaceId','==',b.workspaceId).where('sourceId','==',id).limit(1).get();
      if(found.empty)throw new ApiError(400,'Önce kaynakları analiz edin.');
      sources.push(found.docs[0].data().summary);
    }
    parts=[{text:`Türkçe karşılaştırma matrisi oluştur. Her kaynak için amaç, yöntem, veri kümesi, bulgular, sınırlılıklar sütunlarını kullan. Soruyu dikkate al: ${String(b.question||'').slice(0,2000)}\nAnalizler:\n${sources.join('\n---\n')}`}];
  }
  if(!key)throw new ApiError(503,'GEMINI_API_KEY yapılandırılmamış.');
  let lock;
  if(analysisRef){
    lock=db.doc(`ai_analysis_locks/${analysisRef.id}`);
    const cached=await db.runTransaction(async tx=>{
      const [a,l]=await Promise.all([tx.get(analysisRef),tx.get(lock)]);
      if(a.exists)return a.data().summary;
      if(l.exists && l.data().until> Date.now())throw new ApiError(409,'Analiz zaten sürüyor. Biraz sonra tekrar deneyin.');
      tx.set(lock,{requestId:b.requestId,until:Date.now()+120000});
      return null;
    });
    if(cached)return {text:cached,cached:true};
  }
  let reserved=false, finished=false;
  try{
    await reserve(uid,b.requestId);reserved=true;
    const text=await gemini(parts);
    if(analysisData)analysisData.summary=text;
    await finish(uid,b.requestId,true,analysisRef,analysisData);
    finished=true;
    return {text,cached:false};
  }finally{
    if(reserved && !finished)await finish(uid,b.requestId,false,null,null).catch(()=>{});
    if(lock)await db.runTransaction(async tx=>{const l=await tx.get(lock);if(l.data()?.requestId===b.requestId)tx.delete(lock);}).catch(()=>{});
  }
}
http.createServer(async(req,res)=>{
  try{const data=await handle(req);res.writeHead(200,{'Content-Type':'application/json; charset=utf-8'});res.end(JSON.stringify(data));}
  catch(e){res.writeHead(e.status||500,{'Content-Type':'application/json; charset=utf-8'});res.end(JSON.stringify({error:e.status?e.message:'Hizmet işlemi tamamlayamadı.'}));}
}).listen(Number(process.env.PORT||8787),process.env.HOST||'127.0.0.1',()=>console.log('LitCollab AI service listening.'));
