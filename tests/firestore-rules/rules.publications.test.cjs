const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, deleteDoc, getDocFromServer, serverTimestamp } =
  require('firebase/firestore');

test('Yayın, beğeni ve kaydetme güvenliği', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-publications',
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
      await setDoc(doc(db, 'workspaces/ws1'), { ownerUid: 'owner1', type: 'shared' });
      await setDoc(doc(db, 'workspace_members/ws1_owner1'), {
        workspaceId: 'ws1', uid: 'owner1', role: 'owner',
      });
      await setDoc(doc(db, 'workspace_members/ws1_viewer1'), {
        workspaceId: 'ws1', uid: 'viewer1', role: 'viewer',
      });
      await setDoc(doc(db, 'workspace_documents/doc1'), {
        workspaceId: 'ws1', content: 'Yayımlanacak metin', updatedBy: 'owner1',
      });
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const viewer = env.authenticatedContext('viewer1').firestore();
    const other = env.authenticatedContext('other1').firestore();
    const publication = {
      workspaceId: 'ws1', documentId: 'doc1', title: 'Yayın',
      description: '', visibility: 'public', authorUid: 'owner1',
      publishedAt: stamp(), content: 'Yayımlanacak metin',
      bibliography: '', matrix: '',
    };
    await assertFails(setDoc(doc(viewer, 'publications/pub1'), {
      ...publication, authorUid: 'viewer1',
    }));
    await assertFails(setDoc(doc(owner, 'publications/pub1'), {
      ...publication, privatePdfPath: '/private/file.pdf',
    }));
    await assertSucceeds(setDoc(doc(owner, 'publications/pub1'), publication));
    await assertSucceeds(getDocFromServer(doc(other, 'publications/pub1')));
    await assertSucceeds(setDoc(doc(other, 'likes/6_other1_pub1'), {
      uid: 'other1', publicationId: 'pub1', createdAt: stamp(),
    }));
    await assertSucceeds(setDoc(doc(other, 'saved_items/6_other1_publication_pub1'), {
      uid: 'other1', itemType: 'publication', itemId: 'pub1', savedAt: stamp(),
    }));
    await assertSucceeds(setDoc(doc(other, 'saved_items/6_other1_article_2401.12345'), {
      uid: 'other1', itemType: 'article', itemId: '2401.12345', savedAt: stamp(),
      articleTitle: 'Makale', articleUrl: 'https://arxiv.org/abs/2401.12345',
    }));
    await assertFails(updateDoc(doc(other, 'publications/pub1'), { title: 'Değişti' }));
    await assertSucceeds(updateDoc(doc(owner, 'publications/pub1'), { visibility: 'private' }));
    await assertFails(getDocFromServer(doc(other, 'publications/pub1')));
    await assertFails(setDoc(doc(viewer, 'likes/7_viewer1_pub1'), {
      uid: 'viewer1', publicationId: 'pub1', createdAt: stamp(),
    }));
    await assertSucceeds(getDocFromServer(doc(other, 'saved_items/6_other1_publication_pub1')));
    await assertSucceeds(deleteDoc(doc(other, 'saved_items/6_other1_publication_pub1')));
  } finally {
    await env.cleanup();
  }
});
