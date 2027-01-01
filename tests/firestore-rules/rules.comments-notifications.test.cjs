const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, writeBatch, serverTimestamp, getDocFromServer } =
  require('firebase/firestore');

test('Yorum ve uygulama içi bildirim yetkileri', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-comments',
    firestore: {
      host: '127.0.0.1', port: 8080,
      rules: fs.readFileSync(
        path.resolve(__dirname, '../../firestore.rules'), 'utf8'
      ),
    },
  });
  const stamp = () => serverTimestamp();
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      const batch = writeBatch(db);
      batch.set(doc(db, 'workspaces/ws1'), {
        ownerUid: 'owner1', type: 'shared', title: 'Test',
        description: '', visibility: 'workspace_private',
        createdAt: stamp(), updatedAt: stamp(),
      });
      for (const [uid, role] of [['owner1', 'owner'], ['member1', 'member']]) {
        batch.set(doc(db, 'workspace_members/ws1_' + uid), {
          workspaceId: 'ws1', uid, role, joinedAt: stamp(),
        });
      }
      batch.set(doc(db, 'workspace_documents/doc1'), {
        workspaceId: 'ws1', updatedBy: 'owner1', title: 'Test',
        content: 'Metin', revision: 1, updatedAt: stamp(),
      });
      await batch.commit();
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const member = env.authenticatedContext('member1').firestore();
    const outsider = env.authenticatedContext('outsider1').firestore();
    const comment = {
      targetType: 'document', targetId: 'doc1', authorUid: 'member1',
      anchorText: 'Metin', parentId: '', body: 'Yorum', createdAt: stamp(),
    };
    const notification = {
      uid: 'owner1', type: 'comment', targetId: 'comment1',
      read: false, createdAt: stamp(),
    };
    await assertFails(setDoc(doc(outsider, 'comments/comment1'), {
      ...comment, authorUid: 'outsider1',
    }));
    await assertFails(setDoc(doc(member, 'notifications/comment_comment1'), notification));
    const batch = writeBatch(member);
    batch.set(doc(member, 'comments/comment1'), comment);
    batch.set(doc(member, 'notifications/comment_comment1'), notification);
    await assertSucceeds(batch.commit());
    await assertSucceeds(getDocFromServer(doc(owner, 'comments/comment1')));
    await assertFails(getDocFromServer(doc(outsider, 'comments/comment1')));
    await assertSucceeds(getDocFromServer(doc(owner, 'notifications/comment_comment1')));
    await assertFails(getDocFromServer(doc(member, 'notifications/comment_comment1')));
    await assertFails(updateDoc(doc(member, 'notifications/comment_comment1'), { read: true }));
    await assertSucceeds(updateDoc(doc(owner, 'notifications/comment_comment1'), { read: true }));
    await assertFails(updateDoc(doc(member, 'comments/comment1'), { body: 'Değişti' }));
  } finally {
    await env.cleanup();
  }
});
