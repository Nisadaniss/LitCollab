import 'package:cloud_firestore/cloud_firestore.dart';

class LitRecord {
  final String id;
  final Map<String, dynamic> data;
  const LitRecord(this.id, this.data);
  factory LitRecord.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      LitRecord(doc.id, doc.data() ?? {});
  String text(String key, [String fallback = '']) =>
      data[key]?.toString() ?? fallback;
  int number(String key) => (data[key] as num?)?.toInt() ?? 0;
}

String pairKey(String a, String b) =>
    a.compareTo(b) < 0 ? '${a.length}_${a}_$b' : '${b.length}_${b}_$a';
String savedKey(String uid, String type, String id) =>
    '${uid.length}_${uid}_${type}_$id';
