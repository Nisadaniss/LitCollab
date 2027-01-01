import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../core/document_format.dart';
import '../widgets/formatted_document.dart';
import '../providers/app_state.dart';
import '../widgets/common.dart';
import 'ai_screen.dart';
import 'main_shell.dart' show openPage;

class DocumentEditor extends StatefulWidget {
  final String workspaceId;
  const DocumentEditor({super.key, required this.workspaceId});
  @override
  State<DocumentEditor> createState() => _DocumentEditorState();
}

class _DocumentEditorState extends State<DocumentEditor>
    with WidgetsBindingObserver {
  final title = TextEditingController(), body = TextEditingController();
  LitRecord? document;
  Timer? timer;
  bool loading = true,
      dirty = false,
      saving = false,
      editable = false,
      initialized = false;
  String? error, draftId;
  int baseRevision = 0;
  bool preview = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized) {
      initialized = true;
      load();
    }
  }

  Future<void> load() async {
    final app = context.read<AppState>(), repo = app.repo;
    try {
      final d = await repo.document(widget.workspaceId);
      final member = await repo.get(
        'workspace_members',
        '${widget.workspaceId}_${repo.uid}',
      );
      final id = d?.id ?? 'new_${widget.workspaceId}';
      final draft = await app.local.draft(repo.uid, id);
      if (!mounted) return;
      document = d;
      baseRevision = d?.number('revision') ?? 0;
      draftId = id;
      editable = ['owner', 'admin', 'member'].contains(member?.text('role'));
      title.text = d?.text('title') ?? '';
      body.text = d?.text('content') ?? '';
      if (draft != null && editable) {
        title.text = draft['title'] as String;
        body.text = draft['content'] as String;
        dirty = true;
        baseRevision = draft['revision'] as int;
        if ((draft['revision'] as int) != (d?.number('revision') ?? 0)) error = 'Yerel taslak farklı bir sürüme ait. Kaydetmeden önce güncel belgeyle karşılaştırın.';
      }
      setState(() => loading = false);
    } catch (e) {
      if (mounted) {
        setState(() {
          loading = false;
          error = '$e';
        });
      }
    }
  }

  void changed() {
    if (!dirty) setState(() => dirty = true);
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 700), persist);
  }

  Future<void> persist() async {
    if (!dirty || draftId == null) return;
    final app = context.read<AppState>();
    await app.local.saveDraft(
      app.repo.uid,
      draftId!,
      title.text,
      body.text,
      baseRevision,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && mounted) persist();
  }

  @override
  void dispose() {
    timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    title.dispose();
    body.dispose();
    super.dispose();
  }

  void wrap(String left, String right) {
    final v = body.value, s = v.selection;
    final start = s.isValid ? s.start : v.text.length,
        end = s.isValid ? s.end : v.text.length;
    final replacement = '$left${v.text.substring(start, end)}$right';
    body.value = TextEditingValue(
      text: v.text.replaceRange(start, end, replacement),
      selection: TextSelection.collapsed(offset: start + replacement.length),
    );
    changed();
  }

  Future<void> save() async {
    if (!editable || saving) return;
    if (title.text.trim().isEmpty || title.text.length > 120) {
      throw StateError('Başlık 1–120 karakter olmalı.');
    }
    timer?.cancel();
    setState(() => saving = true);
    final app = context.read<AppState>(), repo = app.repo;
    try {
      await persist();
      await repo.saveDocument(
        widget.workspaceId,
        title.text.trim(),
        body.text,
        id: document?.id,
        revision: baseRevision,
      );
      final fresh = await repo.document(widget.workspaceId);
      if (fresh == null) {
        throw StateError('Sunucu onayı doğrulanamadı. Taslak korundu.');
      }
      await app.local.clearDraft(repo.uid, draftId!);
      if (draftId != fresh.id) await app.local.clearDraft(repo.uid, fresh.id);
      if (mounted) {
        setState(() {
          document = fresh;
          baseRevision = fresh.number('revision');
          draftId = fresh.id;
          dirty = false;
          error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => error = '$e');
      rethrow;
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Future<void> compare() async {
    final fresh = await context.read<AppState>().repo.document(
      widget.workspaceId,
    );
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Belge karşılaştırması'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sunucudaki güncel belge',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SelectableText(fresh?.text('content') ?? 'Belge bulunamadı.'),
              const Divider(),
              const Text(
                'Yerel taslak',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SelectableText(body.text),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Kapat'),
          ),
          if (fresh != null)
            TextButton(
              onPressed: () async {
                await context.read<AppState>().local.clearDraft(
                  context.read<AppState>().repo.uid,
                  draftId!,
                );
                if (!c.mounted || !mounted) return;
                Navigator.pop(c);
                setState(() {
                  document = fresh;
                  baseRevision = fresh.number('revision');
                  draftId = fresh.id;
                  title.text = fresh.text('title');
                  body.text = fresh.text('content');
                  dirty = false;
                  error = null;
                });
              },
              child: const Text('Güncel belgeyi yükle'),
            ),
        ],
      ),
    );
  }

  Future<List<LitRecord>> citations() async {
    if (document == null) return [];
    final repo = context.read<AppState>().repo;
    final s = await repo
        .col('citations')
        .where('documentId', isEqualTo: document!.id)
        .get();
    final list = s.docs.map(LitRecord.fromDoc).toList();
    list.sort((a, b) => a.number('sourceNo').compareTo(b.number('sourceNo')));
    return list;
  }

  Future<void> cite(LitRecord source) async {
    if (document == null) throw StateError('Önce belgeyi kaydedin.');
    final r = context.read<AppState>().repo, id = document!.id;
    final fields = await formDialog(context, 'Alıntı ekle', {
      'Alıntı metni': '',
      'Sayfa (0 bilinmiyor)': '0',
    });
    if (fields == null) return;
    final page = int.tryParse(fields['Sayfa (0 bilinmiyor)']!);
    if (page == null || page < 0) {
      throw StateError('Geçerli sayfa numarası girin.');
    }
    final mappings = await r
        .col('document_sources')
        .where('documentId', isEqualTo: id)
        .get();
    final existing = mappings.docs
        .where((d) => d.data()['sourceId'] == source.id)
        .firstOrNull;
    final n =
        existing?.data()['sourceNo'] as int? ??
        (mappings.docs.fold<int>(
              0,
              (v, d) => v > (d.data()['sourceNo'] as int)
                  ? v
                  : d.data()['sourceNo'] as int,
            ) +
            1);
    final b = r.db.batch(), citation = r.col('citations').doc();
    if (existing == null) {
      final mapping = {'documentId': id, 'sourceId': source.id, 'sourceNo': n};
      b.set(
        r.col('document_sources').doc('${id.length}_${id}_${source.id}'),
        mapping,
      );
      b.set(
        r.col('document_source_numbers').doc('${id.length}_${id}_$n'),
        mapping,
      );
    }
    b.set(citation, {
      'documentId': id,
      'sourceId': source.id,
      'sourceNo': n,
      'text': fields['Alıntı metni'],
      'page': page,
      'createdBy': r.uid,
      'createdAt': r.now,
    });
    b.update(r.col('workspace_articles').doc(source.id), {
      'citationCount': source.number('citationCount') + 1,
      'lastCitationId': citation.id,
    });
    await b.commit();
  }

  Future<void> export() async {
    final refs = document == null
        ? <String>[]
        : await context.read<AppState>().repo.bibliography(document!.id);
    if (!mounted) return;
    final pdf = pw.Document();
    // The bundled PDF font must support Turkish characters.
    final bundle = DefaultAssetBundle.of(context);
    final fontData = await bundle.load('assets/fonts/DejaVuSans.ttf');
    final font = pw.Font.ttf(fontData);
    final bold = pw.Font.ttf(
      await bundle.load('assets/fonts/DejaVuSans-Bold.ttf'),
    );
    final italic = pw.Font.ttf(
      await bundle.load('assets/fonts/DejaVuSans-Oblique.ttf'),
    );
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(base: font, bold: bold, italic: italic),
        build: (_) => [
          pw.Text(title.text, style: pw.TextStyle(fontSize: 22, font: font)),
          pw.SizedBox(height: 16),
          for (final line in formatDocument(body.text)) ...[
            pw.RichText(
              text: pw.TextSpan(
                children: [
                  if (line.bullet) const pw.TextSpan(text: '• '),
                  for (final part in line.parts)
                    pw.TextSpan(
                      text: part.text,
                      style: pw.TextStyle(
                        fontWeight: line.heading || part.bold
                            ? pw.FontWeight.bold
                            : pw.FontWeight.normal,
                        fontStyle: part.italic
                            ? pw.FontStyle.italic
                            : pw.FontStyle.normal,
                        fontSize: line.heading ? 20 : 12,
                        decoration: part.underline
                            ? pw.TextDecoration.underline
                            : pw.TextDecoration.none,
                      ),
                    ),
                ],
              ),
            ),
            pw.SizedBox(height: 4),
          ],
          pw.SizedBox(height: 20),
          pw.Text('Kaynakça', style: pw.TextStyle(fontSize: 16, font: font)),
          for (final c in refs) pw.Text(c),
        ],
      ),
    );
    final bytes = await pdf.save();
    await FilePicker.saveFile(fileName: 'litcollab-belge.pdf', bytes: bytes);
  }

  Future<void> exit() async {
    if (!dirty) {
      Navigator.pop(context);
      return;
    }
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Kaydedilmemiş değişiklikler'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, 'stay'),
            child: const Text('Kal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, 'discard'),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, 'save'),
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
    if (!mounted || choice == null || choice == 'stay') return;
    if (choice == 'save') {
      await runAction(context, save);
      if (dirty || !mounted) return;
    }
    if (choice == 'discard') {
      timer?.cancel();
      await context.read<AppState>().local.clearDraft(
        context.read<AppState>().repo.uid,
        draftId!,
      );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !dirty,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) exit();
    },
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Belge editörü'),
        actions: [
          IconButton(
            tooltip: 'PDF indir',
            onPressed: () => runAction(context, export),
            icon: const Icon(Icons.download),
          ),
          if (editable)
            IconButton(
              tooltip: 'Kaydet',
              onPressed: saving ? null : () => runAction(context, save),
              icon: const Icon(Icons.save),
            ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : PageBody(
              children: [
                if (error != null) ...[
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  if (document != null)
                    TextButton(
                      onPressed: () => runAction(context, compare),
                      child: const Text('Güncel belgeyle karşılaştır'),
                    ),
                ],
                TextField(
                  controller: title,
                  readOnly: !editable || saving,
                  onChanged: (_) => changed(),
                  decoration: const InputDecoration(
                    labelText: 'Çalışma başlığı',
                  ),
                ),
                Wrap(
                  children: [
                    IconButton(
                      tooltip: 'Kalın',
                      onPressed: editable ? () => wrap('**', '**') : null,
                      icon: const Icon(Icons.format_bold),
                    ),
                    IconButton(
                      tooltip: 'İtalik',
                      onPressed: editable ? () => wrap('*', '*') : null,
                      icon: const Icon(Icons.format_italic),
                    ),
                    IconButton(
                      tooltip: 'Altı çizili',
                      onPressed: editable ? () => wrap('__', '__') : null,
                      icon: const Icon(Icons.format_underlined),
                    ),
                    IconButton(
                      tooltip: 'Başlık',
                      onPressed: editable ? () => wrap('\n# ', '\n') : null,
                      icon: const Icon(Icons.title),
                    ),
                    IconButton(
                      tooltip: 'Liste',
                      onPressed: editable ? () => wrap('\n- ', '') : null,
                      icon: const Icon(Icons.format_list_bulleted),
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: () => setState(() => preview = !preview),
                  icon: Icon(preview ? Icons.edit : Icons.visibility),
                  label: Text(preview ? 'Düzenle' : 'Önizleme'),
                ),
                if (preview || !editable)
                  FormattedDocument(content: body.text)
                else
                  TextField(
                    controller: body,
                    readOnly: !editable || saving,
                    onChanged: (_) => changed(),
                    minLines: 12,
                    maxLines: null,
                    decoration: const InputDecoration(
                      hintText: 'Belgenizi yazın',
                    ),
                  ),
                Text(
                  'Kaynaklar',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                StreamPanel<LitRecord>(
                  stream: context.read<AppState>().repo.watch(
                    'workspace_articles',
                    field: 'workspaceId',
                    value: widget.workspaceId,
                  ),
                  item: (s) => ListTile(
                    title: Text(s.text('articleTitle', s.text('displayName'))),
                    trailing: editable && document != null
                        ? IconButton(
                            tooltip: 'Alıntı ekle',
                            icon: const Icon(Icons.format_quote),
                            onPressed: () => runAction(context, () => cite(s)),
                          )
                        : null,
                  ),
                ),
                Text('Kaynakça', style: Theme.of(context).textTheme.titleLarge),
                if (document != null)
                  StreamPanel<LitRecord>(
                    stream: context.read<AppState>().repo.watch(
                      'citations',
                      field: 'documentId',
                      value: document!.id,
                    ),
                    item: (c) => ListTile(
                      title: Text(
                        '[${c.number('sourceNo')}] ${c.text('text')}',
                      ),
                    ),
                  ),
                OutlinedButton.icon(
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (_) => FractionallySizedBox(
                      heightFactor: .9,
                      child: AiScreen(
                        workspaceId: widget.workspaceId,
                        embedded: true,
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('AI asistanı'),
                ),
                if (document != null)
                  TextButton(
                    onPressed: () => openPage(
                      context,
                      VersionHistory(
                        document: document!,
                        workspaceId: widget.workspaceId,
                        editable: editable,
                      ),
                    ),
                    child: const Text('Sürüm geçmişi'),
                  ),
              ],
            ),
    ),
  );
}

class VersionHistory extends StatelessWidget {
  final LitRecord document;
  final String workspaceId;
  final bool editable;
  const VersionHistory({
    super.key,
    required this.document,
    required this.workspaceId,
    required this.editable,
  });
  @override
  Widget build(BuildContext context) {
    final repo = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Sürüm geçmişi')),
      body: PageBody(
        children: [
          StreamPanel<LitRecord>(
            stream: repo.watch(
              'document_versions',
              field: 'documentId',
              value: document.id,
            ),
            item: (v) => InfoCard(
              child: Column(
                children: [
                  Text('Sürüm ${v.number('versionNo')}'),
                  SelectableText(v.text('content')),
                  if (editable)
                    TextButton(
                      onPressed: () => runAction(context, () async {
                        final current = await repo.document(workspaceId);
                        if (current == null) {
                          throw StateError('Belge bulunamadı.');
                        }
                        await repo.saveDocument(
                          workspaceId,
                          v.text('title'),
                          v.text('content'),
                          id: current.id,
                          revision: current.number('revision'),
                        );
                      }),
                      child: const Text('Yeni sürüm olarak geri yükle'),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
