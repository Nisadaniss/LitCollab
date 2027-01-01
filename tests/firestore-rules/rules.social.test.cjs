const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const { doc, setDoc, updateDoc, deleteDoc, writeBatch, serverTimestamp, getDocFromServer } =
  require('firebase/firestore');

test('Arkadaşlık ve takip güvenliği', async () => {
  const env = await initializeTestEnvironment({
    projectId: 'demo-litcollab-social',
    firestore: {
      host: '127.0.0.1', port: 8080,
      rules: fs.readFileSync(path.resolve(__dirname, '../../firestore.rules'), 'utf8'),
    },
  });
  const stamp = () => serverTimestamp();
  const pair = (a, b) => {
    const [x, y] = [a, b].sort();
    return x.length + '_' + x + '_' + y;
  };
  try {
    await env.clearFirestore();
    await env.withSecurityRulesDisabled(async (context) => {
      const db = context.firestore();
      const batch = writeBatch(db);
      for (const uid of ['alice', 'bob', 'carol', 'dave']) {
        batch.set(doc(db, 'users/' + uid), { uid });
        batch.set(doc(db, 'user_profiles/' + uid), {
          uid, visibility: uid === 'carol' ? 'private' : 'public',
        });
      }
      batch.set(doc(db, 'friend_requests/' + pair('alice', 'dave')), {
        fromUid: 'alice', toUid: 'dave', status: 'pending',
        createdAt: new Date(Date.now() - 6 * 24 * 60 * 60 * 1000),
      });
      await batch.commit();
    });
    const alice = env.authenticatedContext('alice').firestore();
    const bob = env.authenticatedContext('bob').firestore();
    const carol = env.authenticatedContext('carol').firestore();
    const dave = env.authenticatedContext('dave').firestore();
    const id = pair('alice', 'bob');
    const request = (db, fromUid, toUid) => setDoc(doc(db, 'friend_requests/' + pair(fromUid, toUid)), {
      fromUid, toUid, status: 'pending', createdAt: stamp(),
    });
    await assertFails(request(alice, 'alice', 'alice'));
    await assertSucceeds(request(alice, 'alice', 'bob'));
    await assertFails(request(bob, 'bob', 'alice'));
    await assertFails(getDocFromServer(doc(carol, 'friend_requests/' + id)));
    await assertFails(updateDoc(doc(alice, 'friend_requests/' + id), { status: 'accepted' }));
    await assertFails(updateDoc(doc(dave, 'friend_requests/' + pair('alice', 'dave')), {
      status: 'accepted',
    }));
    const accept = writeBatch(bob);
    accept.update(doc(bob, 'friend_requests/' + id), { status: 'accepted' });
    accept.set(doc(bob, 'friendships/' + id), {
      uidA: 'alice', uidB: 'bob', createdAt: stamp(),
    });
    await assertSucceeds(accept.commit());
    await assertSucceeds(getDocFromServer(doc(alice, 'friendships/' + id)));
    await assertSucceeds(getDocFromServer(doc(bob, 'friendships/' + id)));
    await assertFails(getDocFromServer(doc(carol, 'friendships/' + id)));
    await assertFails(request(alice, 'alice', 'bob'));
    const follow = (uid) => setDoc(doc(alice, 'follows/5_alice_' + uid), {
      followerUid: 'alice', followedUid: uid, createdAt: stamp(),
    });
    await assertSucceeds(follow('bob'));
    await assertFails(follow('carol'));
    await assertFails(deleteDoc(doc(bob, 'follows/5_alice_bob')));
    await assertSucceeds(deleteDoc(doc(alice, 'follows/5_alice_bob')));
  } finally {
    await env.cleanup();
  }
});
