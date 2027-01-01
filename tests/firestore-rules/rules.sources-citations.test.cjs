const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, deleteDoc, writeBatch, serverTimestamp } =
  require('firebase/firestore');

test('Kaynak ve alıntı tutarlılığı', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-sources',
    firestore: {
      host: '127.0.0.1', port: 8080,
      rules: fs.readFileSync(path.resolve(__dirname, '../../firestore.sources-citations.rules'), 'utf8'),
    },
  });
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      await setDoc(doc(db, 'workspace_members/ws1_owner1'), {
        workspaceId: 'ws1', uid: 'owner1', role: 'owner',
      });
      await setDoc(doc(db, 'workspace_documents/doc1'), {
        workspaceId: 'ws1', updatedBy: 'owner1',
      });
      await setDoc(doc(db, 'workspace_articles/pdf1'), {
        workspaceId: 'ws1', privatePdfRef: 'file1', sourceNo: 1,
      });
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const outsider = env.authenticatedContext('other1').firestore();
    const sourceId = 'a_3_ws1_2401.12345';
    const source = {
      workspaceId: 'ws1', articleId: '2401.12345', articleTitle: 'Makale',
      articleAuthors: 'Yazar', articleYear: 2024, articleDoi: '',
      articleUrl: 'https://arxiv.org/abs/2401.12345',
      addedBy: 'owner1', addedAt: serverTimestamp(), citationCount: 0,
    };
    await assertFails(setDoc(doc(outsider, 'workspace_articles/' + sourceId), {
      ...source, addedBy: 'other1',
    }));
    await assertSucceeds(setDoc(doc(owner, 'workspace_articles/' + sourceId), source));
    const mapping = { documentId: 'doc1', sourceId, sourceNo: 1 };
    const batch = writeBatch(owner);
    batch.set(doc(owner, 'document_sources/4_doc1_' + sourceId), mapping);
    batch.set(doc(owner, 'document_source_numbers/4_doc1_1'), mapping);
    batch.set(doc(owner, 'citations/c1'), {
      ...mapping, text: 'Seçilen metin', page: 1,
      createdBy: 'owner1', createdAt: serverTimestamp(),
    });
    batch.update(doc(owner, 'workspace_articles/' + sourceId), {
      citationCount: 1, lastCitationId: 'c1',
    });
    await assertSucceeds(batch.commit());
    await assertFails(deleteDoc(doc(owner, 'workspace_articles/' + sourceId)));
    await assertFails(deleteDoc(doc(owner, 'citations/c1')));
    await assertFails(updateDoc(doc(owner, 'workspace_articles/pdf1'), {
      citationCount: 100, lastCitationId: 'fake',
    }));
    const remove = writeBatch(owner);
    remove.delete(doc(owner, 'citations/c1'));
    remove.update(doc(owner, 'workspace_articles/' + sourceId), {
      citationCount: 0, lastCitationId: 'c1',
    });
    await assertSucceeds(remove.commit());
    await assertSucceeds(deleteDoc(doc(owner, 'workspace_articles/' + sourceId)));
    await assertFails(deleteDoc(doc(owner, 'workspace_articles/pdf1')));
  } finally {
    await env.cleanup();
  }
});
