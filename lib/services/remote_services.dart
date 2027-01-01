import 'dart:convert';
import 'dart:typed_data';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

class Article {
  final String id, title, authors, year, summary, url, doi;
  const Article(
    this.id,
    this.title,
    this.authors,
    this.year,
    this.summary,
    this.url,
    this.doi,
  );
}

class ArxivService {
  final http.Client client;
  ArxivService(this.client);
  Future<List<Article>> search(String query, {int start = 0}) async {
    if (query.trim().isEmpty) return [];
    final uri = Uri.https('export.arxiv.org', '/api/query', {
      'search_query': 'all:${query.trim()}',
      'start': '$start',
      'max_results': '20',
      'sortBy': 'relevance',
    });
    final response = await client.get(uri).timeout(const Duration(seconds: 25));
    if (response.statusCode != 200) {
      throw StateError('arXiv hizmeti yanıt vermedi (${response.statusCode}).');
    }
    final xml = XmlDocument.parse(utf8.decode(response.bodyBytes));
    return xml
        .findAllElements('entry')
        .map((e) {
          String field(String name) =>
              e
                  .findElements(name)
                  .firstOrNull
                  ?.innerText
                  .trim()
                  .replaceAll(RegExp(r'\s+'), ' ') ??
              '';
          final url = field('id').replaceFirst('http://', 'https://');
          final id = url
              .split('/abs/')
              .last
              .replaceAll('/', '~')
              .replaceFirst(RegExp(r'v\d+$'), '');
          final date = field('published');
          return Article(
            id,
            field('title'),
            e
                .findElements('author')
                .map((a) => a.findElements('name').firstOrNull?.innerText ?? '')
                .join(', '),
            date.length >= 4 ? date.substring(0, 4) : '',
            field('summary'),
            'https://arxiv.org/abs/${id.replaceAll('~', '/')}',
            field('arxiv:doi'),
          );
        })
        .where((a) => a.id.isNotEmpty && a.title.isNotEmpty)
        .toList();
  }
}

class SecureApi {
  final http.Client client;
  final FirebaseAuth auth;
  static const pdfBase = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8080/api',
  );
  static const aiBase = String.fromEnvironment(
    'AI_BASE_URL',
    defaultValue: 'http://10.0.2.2:8787',
  );
  SecureApi(this.client, this.auth);
  Future<Map<String, String>> headers() async {
    final token = await auth.currentUser?.getIdToken();
    if (token == null) throw StateError('Oturum açmanız gerekiyor.');
    return {'Authorization': 'Bearer $token'};
  }

  dynamic decode(http.Response r) {
    if (r.statusCode < 200 || r.statusCode >= 300) {
      try {
        final data = jsonDecode(utf8.decode(r.bodyBytes));
        if (data is Map && data['error'] is String) {
          throw ApiFailure(data['error'] as String);
        }
      } on FormatException {
        /* Non-JSON response. */
      }
      throw StateError('Hizmet işlemi tamamlayamadı (${r.statusCode}).');
    }
    return r.bodyBytes.isEmpty ? null : jsonDecode(utf8.decode(r.bodyBytes));
  }

  Future<Map<String, dynamic>> upload(
    String workspace,
    String name,
    Uint8List bytes,
  ) async {
    if (bytes.length > 10 * 1024 * 1024) {
      throw StateError('PDF en fazla 10 MB olabilir.');
    }
    final req = http.MultipartRequest(
      'POST',
      Uri.parse('$pdfBase/workspaces/$workspace/pdfs'),
    );
    req.headers.addAll(await headers());
    req.files.add(http.MultipartFile.fromBytes('file', bytes, filename: name));
    final r = await http.Response.fromStream(
      await client.send(req).timeout(const Duration(seconds: 90)),
    );
    return Map<String, dynamic>.from(decode(r) as Map);
  }

  Future<Map<String, dynamic>> pdfMetadata(
    String workspace,
    String file,
  ) async {
    final r = await client
        .get(
          Uri.parse('$pdfBase/workspaces/$workspace/pdfs/$file/metadata'),
          headers: await headers(),
        )
        .timeout(const Duration(seconds: 30));
    return Map<String, dynamic>.from(decode(r) as Map);
  }

  Future<Uint8List> download(String workspace, String file) async {
    final r = await client
        .get(
          Uri.parse('$pdfBase/workspaces/$workspace/pdfs/$file'),
          headers: await headers(),
        )
        .timeout(const Duration(seconds: 60));
    if (r.statusCode != 200) {
      throw StateError('PDF indirilemedi (${r.statusCode}).');
    }
    return r.bodyBytes;
  }

  Future<void> deletePdf(String workspace, String file) async {
    final r = await client
        .delete(
          Uri.parse('$pdfBase/workspaces/$workspace/pdfs/$file'),
          headers: await headers(),
        )
        .timeout(const Duration(seconds: 30));
    if (r.statusCode != 204) decode(r);
  }

  Future<String> ask(
    String message, {
    String? workspace,
    Uint8List? pdf,
    List<Map<String, String>> history = const [],
    String? requestId,
  }) async {
    return ai('/v1/chat', {
      'message': message,
      'history': history,
      'workspaceId': ?workspace,
      if (pdf != null) 'pdfBase64': base64Encode(pdf),
    }, requestId: requestId);
  }

  Future<String> ai(
    String path,
    Map<String, dynamic> payload, {
    String? requestId,
  }) async {
    final h = await headers();
    h['Content-Type'] = 'application/json';
    final random = Random.secure();
    final id =
        requestId ??
        List.generate(
          20,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join();
    final r = await client
        .post(
          Uri.parse('$aiBase$path'),
          headers: h,
          body: jsonEncode({...payload, 'requestId': id}),
        )
        .timeout(const Duration(seconds: 100));
    return (decode(r) as Map)['text'] as String;
  }
}

class ApiFailure implements Exception {
  final String message;
  ApiFailure(this.message);
  @override
  String toString() => message;
}
