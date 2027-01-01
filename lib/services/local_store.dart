import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class LocalStore {
  Database? _database;
  Future<Database> get database async => _database ??= await openDatabase(
    p.join(await getDatabasesPath(), 'litcollab.db'),
    version: 1,
    onCreate: (db, _) async {
      await db.execute(
        'CREATE TABLE drafts (uid TEXT NOT NULL, documentId TEXT NOT NULL, title TEXT NOT NULL, content TEXT NOT NULL, revision INTEGER NOT NULL, updatedAt TEXT NOT NULL, PRIMARY KEY(uid, documentId))',
      );
      await db.execute(
        'CREATE TABLE queue (id TEXT PRIMARY KEY, uid TEXT NOT NULL, documentId TEXT NOT NULL, payload TEXT NOT NULL, state TEXT NOT NULL)',
      );
    },
  );
  Future<void> saveDraft(
    String uid,
    String id,
    String title,
    String content,
    int revision,
  ) async {
    await (await database).insert('drafts', {
      'uid': uid,
      'documentId': id,
      'title': title,
      'content': content,
      'revision': revision,
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, Object?>?> draft(String uid, String id) async {
    final rows = await (await database).query(
      'drafts',
      where: 'uid = ? AND documentId = ?',
      whereArgs: [uid, id],
    );
    return rows.firstOrNull;
  }

  Future<void> clearDraft(String uid, String id) async {
    await (await database).delete(
      'drafts',
      where: 'uid = ? AND documentId = ?',
      whereArgs: [uid, id],
    );
  }

  Future<List<Map<String, Object?>>> drafts(String uid) async =>
      (await database).query(
        'drafts',
        where: 'uid = ?',
        whereArgs: [uid],
        orderBy: 'updatedAt DESC',
      );
}
