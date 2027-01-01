import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../providers/app_state.dart';
import '../services/remote_services.dart';
import '../widgets/common.dart';

class AiScreen extends StatefulWidget {
  final String? workspaceId;
  final bool embedded;
  const AiScreen({super.key, this.workspaceId, this.embedded = false});
  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final input = TextEditingController();
  final messages = <({String text, bool user})>[];
  Uint8List? attachment;
  String? filename, workspace;
  bool sending = false;
  @override
  void initState() {
    super.initState();
    workspace = widget.workspaceId;
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  Future<void> attach() async {
    final p = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (p == null) return;
    final f = p, bytes = await p.readAsBytes();
    if (bytes.length > 10 * 1024 * 1024 ||
        bytes.length < 5 ||
        String.fromCharCodes(bytes.take(5)) != '%PDF-') {
      if (mounted) {
        showError(context, 'Geçerli ve en fazla 10 MB bir PDF seçin.');
      }
      return;
    }
    if (mounted) {
      setState(() {
        attachment = bytes;
        filename = f.name;
      });
    }
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty || sending) return;
    setState(() => sending = true);
    try {
      final answer = await context.read<AppState>().api.ask(
        text,
        workspace: workspace,
        pdf: attachment,
        history: [
          for (final m in messages)
            {'role': m.user ? 'user' : 'assistant', 'text': m.text},
        ],
      );
      if (!mounted) return;
      setState(() {
        messages.add((text: text, user: true));
        messages.add((text: answer, user: false));
        input.clear();
        attachment = null;
        filename = null;
      });
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  Future<void> addToDocument(String text) async {
    final r = context.read<AppState>().repo;
    final d = await r.document(workspace!);
    if (d == null) throw StateError('Önce çalışma belgesi oluşturun.');
    if (!mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Belgeye ekle?'),
        content: const Text('Yanıt, belgenin yeni sürümüne eklenecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Ekle'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await r.saveDocument(
        workspace!,
        d.text('title'),
        '${d.text('content')}\n\n$text',
        id: d.id,
        revision: d.number('revision'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    final body = SafeArea(
      child: Column(
        children: [
          if (widget.workspaceId == null)
            FutureBuilder<List<LitRecord>>(
              future: r.workspaces(),
              builder: (context, s) => DropdownButton<String>(
                value: workspace,
                hint: const Text('Bağlam seç'),
                items: [
                  const DropdownMenuItem<String>(
                    value: null,
                    child: Text('Genel sohbet'),
                  ),
                  for (final w in s.data ?? [])
                    DropdownMenuItem(
                      value: w.id,
                      child: Text(
                        w.text('title'),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: sending
                    ? null
                    : (v) => setState(() {
                        workspace = v;
                        messages.clear();
                      }),
              ),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final m in messages)
                  Align(
                    alignment: m.user
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SelectableText(m.text),
                            if (!m.user)
                              Wrap(
                                children: [
                                  IconButton(
                                    tooltip: 'Kopyala',
                                    onPressed: () => Clipboard.setData(
                                      ClipboardData(text: m.text),
                                    ),
                                    icon: const Icon(Icons.copy),
                                  ),
                                  if (workspace != null)
                                    TextButton(
                                      onPressed: () => runAction(
                                        context,
                                        () => addToDocument(m.text),
                                      ),
                                      child: const Text('Belgeye ekle'),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (sending) const LinearProgressIndicator(),
          if (filename != null)
            ListTile(
              title: Text(filename!),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => setState(() {
                  filename = null;
                  attachment = null;
                }),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'PDF ekle',
                  onPressed: sending ? null : () => runAction(context, attach),
                  icon: const Icon(Icons.add),
                ),
                Expanded(
                  child: TextField(
                    controller: input,
                    minLines: 1,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'LitCollab AI’ya sor',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Gönder',
                  onPressed: sending ? null : send,
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    return widget.embedded
        ? Column(
            children: [
              ListTile(
                title: const Text('LitCollab AI'),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Expanded(child: body),
            ],
          )
        : body;
  }
}

class PaperAnalysisScreen extends StatefulWidget {
  final Article? article;
  final String? workspaceId;
  final LitRecord? source;
  const PaperAnalysisScreen({
    super.key,
    this.article,
    this.workspaceId,
    this.source,
  });
  @override
  State<PaperAnalysisScreen> createState() => _PaperAnalysisScreenState();
}

class _PaperAnalysisScreenState extends State<PaperAnalysisScreen> {
  String? result;
  bool busy = false;
  Future<void> analyze() async {
    if (busy) return;
    setState(() => busy = true);
    try {
      final text = await context.read<AppState>().api.ai('/v1/analysis', {
        if (widget.workspaceId != null) 'workspaceId': widget.workspaceId,
        if (widget.source != null) 'sourceId': widget.source!.id,
        if (widget.article != null) 'articleId': widget.article!.id,
      });
      if (mounted) setState(() => result = text);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Makale analizi')),
    body: PageBody(
      children: [
        Text(
          widget.article?.title ??
              widget.source?.text(
                'articleTitle',
                widget.source?.text('displayName') ?? 'Kaynak',
              ) ??
              'Kaynak',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        BusyButton(label: 'Analiz et', onPressed: analyze),
        if (result != null) ...[
          const SizedBox(height: 16),
          SelectableText(result!),
        ],
      ],
    ),
  );
}

class ComparisonScreen extends StatefulWidget {
  final String workspaceId;
  const ComparisonScreen({super.key, required this.workspaceId});
  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  final selected = <String>{};
  final question = TextEditingController();
  String? result;
  @override
  void dispose() {
    question.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = context.read<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Karşılaştırma matrisi')),
      body: PageBody(
        children: [
          StreamPanel<LitRecord>(
            stream: a.repo.watch(
              'workspace_articles',
              field: 'workspaceId',
              value: widget.workspaceId,
            ),
            item: (s) => CheckboxListTile(
              title: Text(s.text('articleTitle', s.text('displayName'))),
              value: selected.contains(s.id),
              onChanged: (v) => setState(() {
                if (v == true && selected.length < 4) {
                  selected.add(s.id);
                } else {
                  selected.remove(s.id);
                }
              }),
            ),
          ),
          TextField(
            controller: question,
            decoration: const InputDecoration(
              labelText: 'Karşılaştırma sorusu (isteğe bağlı)',
            ),
          ),
          BusyButton(
            label: 'Matrisi oluştur',
            onPressed: () async {
              if (selected.length < 2) {
                throw StateError('2–4 analiz edilmiş kaynak seçin.');
              }
              final text = await a.api.ai('/v1/compare', {
                'workspaceId': widget.workspaceId,
                'sourceIds': selected.toList(),
                'question': question.text,
              });
              if (mounted) setState(() => result = text);
            },
          ),
          if (result != null) ...[
            SelectableText(result!),
            TextButton(
              onPressed: () => runAction(context, () async {
                final d = await a.repo.document(widget.workspaceId);
                if (d == null) throw StateError('Önce belge oluşturun.');
                await a.repo.saveDocument(
                  widget.workspaceId,
                  d.text('title'),
                  '${d.text('content')}\n\n${result!}',
                  id: d.id,
                  revision: d.number('revision'),
                );
              }),
              child: const Text('Belgeye ekle'),
            ),
          ],
        ],
      ),
    );
  }
}
