const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, writeBatch, serverTimestamp, getDocFromServer } =
  require('firebase/firestore');

test('Free kapasite ve belge sürümleri', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-versions',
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
      await Promise.all(['guest1', 'guest2', 'guest3'].map(uid =>
        setDoc(doc(db, 'users/' + uid), { uid })
      ));
    });
    const owner = env.authenticatedContext('owner1').firestore();
    const guest = env.authenticatedContext('guest1').firestore();
    const stamp = () => serverTimestamp();
    const setup = writeBatch(owner);
    setup.set(doc(owner, 'workspaces/ws1'), {
      title: 'Test', description: '', type: 'shared',
      visibility: 'workspace_private', ownerUid: 'owner1',
      createdAt: stamp(), updatedAt: stamp(),
    });
    setup.set(doc(owner, 'workspace_members/ws1_owner1'), {
      workspaceId: 'ws1', uid: 'owner1', role: 'owner', joinedAt: stamp(),
    });
    await assertSucceeds(setup.commit());

    function invite(uid, used) {
      const batch = writeBatch(owner);
      const id = 'ws1_' + uid;
      batch.set(doc(owner, 'workspace_invitations/' + id), {
        workspaceId: 'ws1', fromUid: 'owner1', toUid: uid,
        status: 'pending', createdAt: stamp(),
      });
      const capacity = { used, lastInviteId: id, updatedAt: stamp() };
      if (used === 2) batch.set(doc(owner, 'workspace_capacity/ws1'), capacity);
      else batch.update(doc(owner, 'workspace_capacity/ws1'), capacity);
      return batch.commit();
    }
    // Sahip dahil üç yer. Bekleyen davetler de yer ayırır.
    await assertSucceeds(invite('guest1', 2));
    await assertSucceeds(invite('guest2', 3));
    await assertFails(invite('guest3', 4));
    await assertFails(updateDoc(doc(guest, 'workspace_capacity/ws1'), { used: 1 }));

    function saveVersion(revision, content) {
      const batch = writeBatch(owner);
      const document = {
        workspaceId: 'ws1', title: 'Belge', content,
        updatedBy: 'owner1', updatedAt: stamp(), revision,
      };
      batch.set(doc(owner, 'workspace_documents/doc1'), document);
      batch.set(doc(owner, 'document_versions/doc1_' + revision), {
        documentId: 'doc1', versionNo: revision, title: 'Belge',
        content, authorUid: 'owner1', createdAt: stamp(),
      });
      return batch.commit();
    }
    await assertSucceeds(saveVersion(1, 'İlk sürüm'));
    // Sürüm kaydı olmadan belge güncellenemez.
    await assertFails(updateDoc(doc(owner, 'workspace_documents/doc1'), {
      content: 'Eksik kayıt', revision: 2, updatedBy: 'owner1', updatedAt: stamp(),
    }));
    await assertSucceeds(saveVersion(2, 'İkinci sürüm'));
    await assertFails(getDocFromServer(doc(owner, 'document_versions/doc1_1')));
    await env.withSecurityRulesDisabled(async (context) => {
      await setDoc(doc(context.firestore(), 'subscriptions/owner1'), {
        uid: 'owner1', plan: 'premium', startedAt: stamp(),
      });
    });
    await assertSucceeds(getDocFromServer(doc(owner, 'document_versions/doc1_1')));
    await assertFails(updateDoc(doc(owner, 'document_versions/doc1_1'), {
      content: 'Eski sürümü değiştirme',
    }));
    await assertFails(getDocFromServer(doc(guest, 'workspace_documents/doc1')));
  } finally {
    await env.cleanup();
  }
});
