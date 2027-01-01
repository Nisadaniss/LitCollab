const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, writeBatch, serverTimestamp, getDocFromServer } =
  require('firebase/firestore');

test('Görev yetkileri ve değişiklik geçmişi', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-tasks',
    firestore: {
      host: '127.0.0.1', port: 8080,
      rules: fs.readFileSync(
        path.resolve(__dirname, '../../firestore.rules'), 'utf8'
      ),
    },
  });
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      const batch = writeBatch(db);
      batch.set(doc(db, 'workspaces/ws1'), {
        title: 'Test', description: '', type: 'shared',
        visibility: 'workspace_private', ownerUid: 'owner1',
        createdAt: serverTimestamp(), updatedAt: serverTimestamp(),
      });
      for (const [uid, role] of [
        ['owner1', 'owner'], ['member1', 'member'], ['viewer1', 'viewer'],
      ]) {
        batch.set(doc(db, 'workspace_members/ws1_' + uid), {
          workspaceId: 'ws1', uid, role, joinedAt: serverTimestamp(),
        });
      }
      await batch.commit();
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const member = env.authenticatedContext('member1').firestore();
    const viewer = env.authenticatedContext('viewer1').firestore();
    const outsider = env.authenticatedContext('outsider1').firestore();
    const stamp = () => serverTimestamp();
    function save(db, actor, revision, status) {
      const batch = writeBatch(db);
      const task = {
        workspaceId: 'ws1', title: 'Kaynakları incele', description: '',
        dueDate: new Date('2030-01-01T12:00:00Z'), createdBy: 'owner1',
        assigneeUid: 'member1', status, revision,
      };
      batch.set(doc(db, 'tasks/task1'), task);
      batch.set(doc(db, 'task_assignments/task1_' + revision), {
        taskId: 'task1', revision, assigneeUid: 'member1', status,
        changedBy: actor, changedAt: stamp(),
      });
      return batch.commit();
    }
    await assertFails(save(member, 'member1', 1, 'assigned'));
    await assertSucceeds(save(owner, 'owner1', 1, 'assigned'));
    await assertSucceeds(getDocFromServer(doc(viewer, 'tasks/task1')));
    await assertFails(getDocFromServer(doc(outsider, 'tasks/task1')));
    await assertFails(save(viewer, 'viewer1', 2, 'accepted'));
    await assertFails(updateDoc(doc(member, 'tasks/task1'), {
      status: 'accepted', revision: 2,
    }));
    await assertSucceeds(save(member, 'member1', 2, 'accepted'));
    await assertSucceeds(save(member, 'member1', 3, 'completed'));
    await assertFails(updateDoc(doc(owner, 'task_assignments/task1_1'), {
      status: 'completed',
    }));
  } finally {
    await env.cleanup();
  }
});
