const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');

const {
  initializeTestEnvironment,
  assertSucceeds,
  assertFails,
} = require('@firebase/rules-unit-testing');

const {
  doc,
  setDoc,
  getDocFromServer,
  writeBatch,
  serverTimestamp,
} = require('firebase/firestore');

test('LitCollab temel güvenlik kuralları', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab',
    firestore: {
      host: '127.0.0.1',
      port: 8080,
      rules: fs.readFileSync(
        path.resolve(__dirname, '../../firestore.rules'),
        'utf8'
      ),
    },
  });

  try {
    await env.clearFirestore();

    const owner = env.authenticatedContext('owner1').firestore();
    const other = env.authenticatedContext('other1').firestore();
    const guest = env.unauthenticatedContext().firestore();

    // Çalışma alanı ve sahip üyeliği birlikte oluşturulur.
    const batch = writeBatch(owner);

    batch.set(doc(owner, 'workspaces/ws1'), {
      title: 'Test çalışması',
      description: 'Güvenlik testi',
      type: 'shared',
      visibility: 'workspace_private',
      ownerUid: 'owner1',
      createdAt: serverTimestamp(),
      updatedAt: serverTimestamp(),
    });

    batch.set(doc(owner, 'workspace_members/ws1_owner1'), {
      workspaceId: 'ws1',
      uid: 'owner1',
      role: 'owner',
      joinedAt: serverTimestamp(),
    });

    await assertSucceeds(batch.commit());

    // Sahip kendi çalışma alanını okuyabilir.
    await assertSucceeds(
      getDocFromServer(doc(owner, 'workspaces/ws1'))
    );

    // Diğer kullanıcı ve misafir okuyamaz.
    await assertFails(
      getDocFromServer(doc(other, 'workspaces/ws1'))
    );

    await assertFails(
      getDocFromServer(doc(guest, 'workspaces/ws1'))
    );

    // Başkası kendisini sahip olarak ekleyemez.
    await assertFails(
      setDoc(doc(other, 'workspace_members/ws1_other1'), {
        workspaceId: 'ws1',
        uid: 'other1',
        role: 'owner',
        joinedAt: serverTimestamp(),
      })
    );
  } finally {
    await env.cleanup();
  }
});