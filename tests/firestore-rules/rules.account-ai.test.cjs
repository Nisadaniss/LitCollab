const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, getDocFromServer, serverTimestamp } =
  require('firebase/firestore');

test('Hesap, AI kayıtları ve geri bildirim güvenliği', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-account-ai',
    firestore: {
      host: '127.0.0.1', port: 8080,
      rules: fs.readFileSync(path.resolve(__dirname, '../../firestore.rules'), 'utf8'),
    },
  });
  const stamp = () => serverTimestamp();
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      await setDoc(doc(db, 'workspace_members/ws1_alice'), {
        workspaceId: 'ws1', uid: 'alice', role: 'member',
      });
      await setDoc(doc(db, 'workspace_articles/source1'), {
        workspaceId: 'ws1', privatePdfRef: 'private1',
      });
      await setDoc(doc(db, 'paper_analyses/private1'), {
        workspaceId: 'ws1', sourceId: 'source1', pdfHash: 'hash',
      });
      await setDoc(doc(db, 'articles/article1'), { title: 'Makale' });
      await setDoc(doc(db, 'paper_analyses/public1'), {
        workspaceId: null, articleId: 'article1',
      });
      await setDoc(doc(db, 'ai_usage/alice'), {
        uid: 'alice', date: '2027-01-01', count: 2, reservedCount: 0,
      });
    });
    const alice = env.authenticatedContext('alice').firestore();
    const bob = env.authenticatedContext('bob').firestore();
    await assertSucceeds(setDoc(doc(alice, 'subscriptions/alice'), {
      uid: 'alice', plan: 'free', startedAt: stamp(),
    }));
    await assertFails(updateDoc(doc(alice, 'subscriptions/alice'), { plan: 'premium' }));
    await assertSucceeds(getDocFromServer(doc(alice, 'ai_usage/alice')));
    await assertFails(getDocFromServer(doc(bob, 'ai_usage/alice')));
    await assertFails(updateDoc(doc(alice, 'ai_usage/alice'), { count: 0 }));
    await assertSucceeds(getDocFromServer(doc(alice, 'paper_analyses/private1')));
    await assertFails(getDocFromServer(doc(bob, 'paper_analyses/private1')));
    await assertSucceeds(getDocFromServer(doc(bob, 'paper_analyses/public1')));
    await assertFails(setDoc(doc(bob, 'paper_analyses/fake'), {
      workspaceId: null, articleId: 'article1',
    }));
    await assertSucceeds(setDoc(doc(alice, 'feedback/f1'), {
      uid: 'alice', topic: 'Yardım', message: 'Geri bildirim', createdAt: stamp(),
    }));
    await assertFails(getDocFromServer(doc(bob, 'feedback/f1')));
    await assertFails(setDoc(doc(bob, 'feedback/f2'), {
      uid: 'alice', topic: 'Sahte', message: 'Mesaj', createdAt: stamp(),
    }));
  } finally {
    await env.cleanup();
  }
});
