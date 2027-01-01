const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, writeBatch, serverTimestamp, getDocFromServer } =
  require('firebase/firestore');

test('Davet ve kapasite akışı', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-invites',
    firestore: {
      host: '127.0.0.1',
      port: 8080,
      rules: fs.readFileSync(
        process.env.LITCOLLAB_RULES_FILE || path.resolve(__dirname, '../../firestore.rules'),
        'utf8'
      ),
    },
  });
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      await setDoc(doc(db, 'users/guest1'), { uid: 'guest1' });
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const guest = env.authenticatedContext('guest1').firestore();
    const outsider = env.authenticatedContext('outsider1').firestore();
    const stamp = () => serverTimestamp();
    const workspaceId = 'ws1';
    const inviteId = 'ws1_guest1';
    const setup = writeBatch(owner);
    setup.set(doc(owner, 'workspaces/ws1'), {
      title: 'Test', description: '', type: 'shared',
      visibility: 'workspace_private', ownerUid: 'owner1',
      createdAt: stamp(), updatedAt: stamp(),
    });
    setup.set(doc(owner, 'workspace_members/ws1_owner1'), {
      workspaceId, uid: 'owner1', role: 'owner', joinedAt: stamp(),
    });
    await assertSucceeds(setup.commit());
    const invite = writeBatch(owner);
    invite.set(doc(owner, 'workspace_invitations/' + inviteId), {
      workspaceId, fromUid: 'owner1', toUid: 'guest1',
      status: 'pending', createdAt: stamp(),
    });
    invite.set(doc(owner, 'workspace_capacity/ws1'), {
      used: 2, lastInviteId: inviteId, updatedAt: stamp(),
    });
    await assertSucceeds(invite.commit());
    const accept = writeBatch(guest);
    accept.update(doc(guest, 'workspace_invitations/' + inviteId), { status: 'accepted' });
    accept.set(doc(guest, 'workspace_members/' + inviteId), {
      workspaceId, uid: 'guest1', role: 'member', joinedAt: stamp(),
    });
    await assertSucceeds(accept.commit());
    await assertSucceeds(getDocFromServer(doc(guest, 'workspaces/ws1')));
    await assertFails(getDocFromServer(doc(outsider, 'workspaces/ws1')));
    await assertFails(updateDoc(doc(guest, 'workspace_capacity/ws1'), {
      used: 1, lastInviteId: inviteId, updatedAt: stamp(),
    }));
    const remove = writeBatch(owner);
    remove.delete(doc(owner, 'workspace_members/' + inviteId));
    remove.update(doc(owner, 'workspace_capacity/ws1'), {
      used: 1, lastInviteId: inviteId, updatedAt: stamp(),
    });
    await assertSucceeds(remove.commit());
    await assertFails(getDocFromServer(doc(guest, 'workspaces/ws1')));
  } finally {
    await env.cleanup();
  }
});
