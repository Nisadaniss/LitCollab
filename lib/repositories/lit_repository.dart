import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/record.dart';

class LitRepository {
  final FirebaseFirestore db;
  final FirebaseAuth auth;
  LitRepository(this.db, this.auth);
  String get uid => auth.currentUser!.uid;
  FieldValue get now => FieldValue.serverTimestamp();
  CollectionReference<Map<String, dynamic>> col(String name) =>
      db.collection(name);
  Stream<List<LitRecord>> watch(String name, {String? field, Object? value}) {
    Query<Map<String, dynamic>> q = col(name);
    if (field != null) q = q.where(field, isEqualTo: value);
    return q.snapshots().map((s) => s.docs.map(LitRecord.fromDoc).toList());
  }

  Future<LitRecord?> get(String name, String id) async {
    final d = await col(name).doc(id).get();
    return d.exists ? LitRecord.fromDoc(d) : null;
  }

  Future<void> register(
    String email,
    String password,
    String name,
    String university,
    String department,
  ) async {
    await auth.createUserWithEmailAndPassword(email: email, password: password);
    await ensureProfile(name, university, department);
  }

  Future<void> ensureProfile(
    String name,
    String university,
    String department,
  ) async {
    final user = auth.currentUser!;
    final batch = db.batch();
    if (!(await col('users').doc(user.uid).get()).exists) {
      batch.set(col('users').doc(user.uid), {
        'uid': user.uid,
        'email': user.email,
        'platformRole': 'user',
        'createdAt': now,
      });
    }
    if (!(await col('user_profiles').doc(user.uid).get()).exists) {
      batch.set(col('user_profiles').doc(user.uid), {
        'uid': user.uid,
        'displayName': name,
        'university': university,
        'department': department,
        'bio': '',
        'photoUrl': '',
        'visibility': 'public',
      });
    }
    if (!(await col('subscriptions').doc(user.uid).get()).exists) {
      batch.set(col('subscriptions').doc(user.uid), {
        'uid': user.uid,
        'plan': 'free',
        'startedAt': now,
      });
    }
    await batch.commit();
  }

  Stream<List<LitRecord>> memberships() =>
      watch('workspace_members', field: 'uid', value: uid);
  Future<List<LitRecord>> workspaces() async {
    final m = await col('workspace_members').where('uid', isEqualTo: uid).get();
    final results = await Future.wait(
      m.docs.map((d) => get('workspaces', d.data()['workspaceId'] as String)),
    );
    return results.whereType<LitRecord>().toList();
  }

  Future<String> createWorkspace(
    String title,
    String description,
    bool shared,
  ) async {
    final ref = col('workspaces').doc();
    final batch = db.batch();
    batch.set(ref, {
      'title': title,
      'description': description,
      'type': shared ? 'shared' : 'individual',
      'visibility': shared ? 'workspace_private' : 'private',
      'ownerUid': uid,
      'createdAt': now,
      'updatedAt': now,
    });
    batch.set(col('workspace_members').doc('${ref.id}_$uid'), {
      'workspaceId': ref.id,
      'uid': uid,
      'role': 'owner',
      'joinedAt': now,
    });
    await batch.commit();
    return ref.id;
  }

  Future<LitRecord?> document(String workspaceId) async {
    final s = await col('workspace_documents')
        .where('workspaceId', isEqualTo: workspaceId)
        .limit(1)
        .get();
    return s.docs.isEmpty ? null : LitRecord.fromDoc(s.docs.first);
  }

  Future<void> saveDocument(
    String workspaceId,
    String title,
    String content, {
    String? id,
    int revision = 0,
  }) async {
    final ref = col('workspace_documents').doc(id ?? workspaceId);
    if (id == null) {
      final b = db.batch();
      b.set(ref, {
        'workspaceId': workspaceId,
        'title': title,
        'content': content,
        'updatedBy': uid,
        'updatedAt': now,
        'revision': 1,
      });
      b.set(col('document_versions').doc('${ref.id}_1'), {
        'documentId': ref.id,
        'versionNo': 1,
        'title': title,
        'content': content,
        'authorUid': uid,
        'createdAt': now,
      });
      await b.commit();
      return;
    }
    await db.runTransaction((tx) async {
      final old = await tx.get(ref);
      final current = (old.data()?['revision'] as num?)?.toInt() ?? 0;
      if (current != revision) {
        throw StateError(
          'Belge başka bir cihazda değişti. Taslağınız korundu.',
        );
      }
      final next = current + 1;
      tx.set(ref, {
        'workspaceId': workspaceId,
        'title': title,
        'content': content,
        'updatedBy': uid,
        'updatedAt': now,
        'revision': next,
      });
      tx.set(col('document_versions').doc('${ref.id}_$next'), {
        'documentId': ref.id,
        'versionNo': next,
        'title': title,
        'content': content,
        'authorUid': uid,
        'createdAt': now,
      });
    });
  }

  Future<void> updateProfile(
    String name,
    String university,
    String department,
    String bio,
    String visibility,
  ) => col('user_profiles').doc(uid).set({
    'uid': uid,
    'displayName': name,
    'university': university,
    'department': department,
    'bio': bio,
    'photoUrl': '',
    'visibility': visibility,
  });
  Future<void> saveItem(String type, String id, {String? title}) async {
    final ref = col('saved_items').doc(savedKey(uid, type, id));
    final old = await col('saved_items')
        .where('uid', isEqualTo: uid)
        .where('itemType', isEqualTo: type)
        .where('itemId', isEqualTo: id)
        .get();
    if (old.docs.isNotEmpty) {
      await ref.delete();
      return;
    }
    await ref.set({
      'uid': uid,
      'itemType': type,
      'itemId': id,
      'savedAt': now,
      if (type == 'article') ...{
        'articleTitle': title ?? id,
        'articleUrl': 'https://arxiv.org/abs/${id.replaceAll('~', '/')}',
      },
    });
  }

  Future<void> like(String id) async {
    final ref = col('likes').doc('${uid.length}_${uid}_$id');
    final old = await col('likes')
        .where('uid', isEqualTo: uid)
        .where('publicationId', isEqualTo: id)
        .get();
    if (old.docs.isNotEmpty) {
      await ref.delete();
    } else {
      await ref.set({'uid': uid, 'publicationId': id, 'createdAt': now});
    }
  }

  Future<void> createTask(
    String workspaceId,
    String title,
    String description,
    String assignee,
    DateTime due,
  ) async {
    final ref = col('tasks').doc();
    final b = db.batch();
    b.set(ref, {
      'workspaceId': workspaceId,
      'title': title,
      'description': description,
      'dueDate': Timestamp.fromDate(due),
      'createdBy': uid,
      'assigneeUid': assignee,
      'status': 'assigned',
      'revision': 1,
    });
    b.set(col('task_assignments').doc('${ref.id}_1'), {
      'taskId': ref.id,
      'revision': 1,
      'assigneeUid': assignee,
      'status': 'assigned',
      'changedAt': now,
      'changedBy': uid,
    });
    if (assignee != uid) {
      b.set(col('notifications').doc('task_${ref.id}_1'), {
        'uid': assignee,
        'type': 'task',
        'targetId': '${ref.id}_1',
        'read': false,
        'createdAt': now,
      });
    }
    await b.commit();
  }

  Future<void> changeTask(
    LitRecord task,
    String status, {
    String? assignee,
  }) async {
    final ref = col('tasks').doc(task.id);
    await db.runTransaction((tx) async {
      final old = (await tx.get(ref)).data()!;
      final revision = (old['revision'] as num).toInt() + 1;
      final who = assignee ?? old['assigneeUid'] as String;
      tx.update(ref, {
        'status': status,
        'assigneeUid': who,
        'revision': revision,
      });
      tx.set(col('task_assignments').doc('${task.id}_$revision'), {
        'taskId': task.id,
        'revision': revision,
        'assigneeUid': who,
        'status': status,
        'changedAt': now,
        'changedBy': uid,
      });
      final recipient = status == 'assigned' ? who : old['createdBy'] as String;
      if (recipient != uid) {
        final target = '${task.id}_$revision';
        tx.set(col('notifications').doc('task_$target'), {
          'uid': recipient,
          'type': 'task',
          'targetId': target,
          'read': false,
          'createdAt': now,
        });
      }
    });
  }

  Future<List<String>> bibliography(String documentId) async {
    final q = await col('document_sources')
        .where('documentId', isEqualTo: documentId)
        .get();
    final mappings = q.docs.map(LitRecord.fromDoc).toList()
      ..sort((a, b) => a.number('sourceNo').compareTo(b.number('sourceNo')));
    final result = <String>[];
    for (final m in mappings) {
      final source = await get('workspace_articles', m.text('sourceId'));
      if (source == null) continue;
      final title = source.text('articleTitle', 'Özel PDF kaynağı');
      final details = [
        source.text('articleAuthors'),
        title,
        source.text('articleYear'),
        source.text('articleDoi'),
        source.text('articleUrl'),
      ].where((v) => v.isNotEmpty).join('. ');
      result.add('[${m.number('sourceNo')}] $details');
    }
    return result;
  }

  Future<void> publish(
    String workspaceId,
    LitRecord document,
    String title,
    String description,
    String visibility,
  ) async {
    final refs = await bibliography(document.id);
    await col('publications').add({
      'workspaceId': workspaceId,
      'documentId': document.id,
      'title': title,
      'description': description,
      'visibility': visibility,
      'authorUid': uid,
      'publishedAt': now,
      'content': document.text('content'),
      'bibliography': refs.join('\n'),
      'matrix': '',
    });
  }

  Future<void> feedback(String topic, String message) => col('feedback')
      .add({'uid': uid, 'topic': topic, 'message': message, 'createdAt': now})
      .then((_) {});
}
