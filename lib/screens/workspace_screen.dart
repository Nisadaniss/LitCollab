import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../providers/app_state.dart';
import '../services/remote_services.dart';
import '../widgets/common.dart';
import 'ai_screen.dart';
import 'document_editor.dart';
import 'workspace_management.dart';
import 'main_shell.dart' show openPage;

class WorkspacesScreen extends StatefulWidget {
  final Article? article;
  const WorkspacesScreen({super.key, this.article});
  @override
  State<WorkspacesScreen> createState() => _WorkspacesScreenState();
}

class _WorkspacesScreenState extends State<WorkspacesScreen> {
  String filter = 'Tümü';
  @override
  Widget build(BuildContext context) {
    final repo = context.read<AppState>().repo;
    final content = PageBody(
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final f in ['Tümü', 'Bireysel', 'Ortak'])
              ChoiceChip(
                label: Text(f),
                selected: filter == f,
                onSelected: (_) => setState(() => filter = f),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (widget.article == null)
          FilledButton.icon(
            onPressed: () async {
              final data = await formDialog(context, 'Yeni çalışma', {
                'Başlık': '',
                'Açıklama': '',
              });
              if (data == null || !context.mounted) return;
              final shared = await showDialog<bool>(
                context: context,
                builder: (c) => SimpleDialog(
                  title: const Text('Çalışma türü'),
                  children: [
                    SimpleDialogOption(
                      onPressed: () => Navigator.pop(c, false),
                      child: const Text('Bireysel'),
                    ),
                    SimpleDialogOption(
                      onPressed: () => Navigator.pop(c, true),
                      child: const Text('Ortak'),
                    ),
                  ],
                ),
              );
              if (shared == null || !context.mounted) return;
              await runAction(context, () async {
                if (data['Başlık']!.length > 120 ||
                    data['Açıklama']!.length > 500) {
                  throw StateError(
                    'Başlık 120, açıklama 500 karakteri aşamaz.',
                  );
                }
                final id = await repo.createWorkspace(
                  data['Başlık']!,
                  data['Açıklama']!,
                  shared,
                );
                final w = await repo.get('workspaces', id);
                if (context.mounted && w != null) {
                  openPage(context, WorkspaceDetail(workspace: w));
                }
              });
            },
            icon: const Icon(Icons.add),
            label: const Text('Yeni çalışma'),
          ),
        StreamPanel<LitRecord>(
          stream: repo.memberships(),
          empty: 'Henüz çalışma yok.',
          item: (m) => FutureBuilder<LitRecord?>(
            future: repo.get('workspaces', m.text('workspaceId')),
            builder: (context, s) {
              if (s.hasError) return Text('${s.error}');
              if (!s.hasData) return const SizedBox.shrink();
              final w = s.data!;
              if ((filter == 'Bireysel' && w.text('type') != 'individual') ||
                  (filter == 'Ortak' && w.text('type') != 'shared')) {
                return const SizedBox.shrink();
              }
              return InfoCard(
                child: ListTile(
                  title: Text(w.text('title')),
                  subtitle: Text(w.text('description')),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    if (widget.article == null) {
                      openPage(context, WorkspaceDetail(workspace: w));
                      return;
                    }
                    final a = widget.article!;
                    await runAction(context, () async {
                      final id = 'a_${w.id.length}_${w.id}_${a.id}';
                      final q = await repo
                          .col('workspace_articles')
                          .where('workspaceId', isEqualTo: w.id)
                          .where('articleId', isEqualTo: a.id)
                          .get();
                      if (q.docs.isEmpty) {
                        await repo.col('workspace_articles').doc(id).set({
                          'workspaceId': w.id,
                          'articleId': a.id,
                          'articleTitle': a.title,
                          'articleAuthors': a.authors,
                          'articleYear': int.tryParse(a.year) ?? 1900,
                          'articleDoi': a.doi,
                          'articleUrl': a.url,
                          'addedBy': repo.uid,
                          'addedAt': repo.now,
                          'citationCount': 0,
                        });
                      }
                      if (context.mounted) Navigator.pop(context);
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
    return widget.article == null
        ? content
        : Scaffold(
            appBar: AppBar(title: const Text('Çalışmaya ekle')),
            body: content,
          );
  }
}

class WorkspaceDetail extends StatelessWidget {
  final LitRecord workspace;
  const WorkspaceDetail({super.key, required this.workspace});
  @override
  Widget build(BuildContext context) {
    final state = context.read<AppState>(),
        repo = state.repo,
        id = workspace.id;
    final shared = workspace.text('type') == 'shared';
    return Scaffold(
      appBar: AppBar(title: Text(workspace.text('title'))),
      body: PageBody(
        children: [
          Text(workspace.text('description')),
          Wrap(
            spacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () =>
                    openPage(context, DocumentEditor(workspaceId: id)),
                icon: const Icon(Icons.edit_document),
                label: const Text('Belge editörü'),
              ),
              if (shared)
                OutlinedButton.icon(
                  onPressed: () =>
                      openPage(context, MembersScreen(workspaceId: id)),
                  icon: const Icon(Icons.people_outline),
                  label: const Text('Üyeler'),
                ),
              if (shared)
                OutlinedButton.icon(
                  onPressed: () =>
                      openPage(context, TasksScreen(workspaceId: id)),
                  icon: const Icon(Icons.task_outlined),
                  label: const Text('Görevler'),
                ),
              OutlinedButton.icon(
                onPressed: () =>
                    openPage(context, ComparisonScreen(workspaceId: id)),
                icon: const Icon(Icons.table_chart_outlined),
                label: const Text('Karşılaştır'),
              ),
              OutlinedButton.icon(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (_) => FractionallySizedBox(
                    heightFactor: .9,
                    child: AiScreen(workspaceId: id, embedded: true),
                  ),
                ),
                icon: const Icon(Icons.auto_awesome),
                label: const Text('AI asistanı'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Kaynaklar', style: Theme.of(context).textTheme.titleLarge),
          BusyButton(
            label: 'PDF yükle',
            onPressed: () async {
              final picked = await FilePicker.pickFile(
                type: FileType.custom,
                allowedExtensions: ['pdf'],
              );
              if (picked == null) return;
              final file = picked;
              await state.api.upload(id, file.name, await file.readAsBytes());
            },
          ),
          StreamPanel<LitRecord>(
            stream: repo.watch(
              'workspace_articles',
              field: 'workspaceId',
              value: id,
            ),
            empty: 'Henüz kaynak yok.',
            item: (s) => InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.text('articleTitle', 'Özel PDF'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (s.data.containsKey('privatePdfRef'))
                    FutureBuilder<Map<String, dynamic>>(
                      future: state.api.pdfMetadata(
                        id,
                        s.text('privatePdfRef'),
                      ),
                      builder: (context, meta) => meta.hasError
                          ? Text('PDF bilgisi alınamadı: ${meta.error}')
                          : Text(
                              meta.hasData
                                  ? '${meta.data!['displayName']} · ${meta.data!['pageCount']} sayfa'
                                  : 'PDF bilgisi yükleniyor',
                            ),
                    ),
                  Text(s.text('articleAuthors')),
                  if (s.data.containsKey('privatePdfRef'))
                    Wrap(
                      children: [
                        TextButton(
                          onPressed: () => runAction(context, () async {
                            final bytes = await state.api.download(
                              id,
                              s.text('privatePdfRef'),
                            );
                            await FilePicker.saveFile(
                              fileName: 'litcollab-kaynak.pdf',
                              bytes: bytes,
                            );
                          }),
                          child: const Text('PDF indir'),
                        ),
                        TextButton(
                          onPressed: () => openPage(
                            context,
                            PaperAnalysisScreen(workspaceId: id, source: s),
                          ),
                          child: const Text('Analiz et'),
                        ),
                        TextButton(
                          onPressed: () => runAction(context, () async {
                            final ok = await showDialog<bool>(
                              context: context,
                              builder: (c) => AlertDialog(
                                title: const Text('PDF kaldırılsın mı?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(c, false),
                                    child: const Text('Vazgeç'),
                                  ),
                                  FilledButton(
                                    onPressed: () => Navigator.pop(c, true),
                                    child: const Text('Kaldır'),
                                  ),
                                ],
                              ),
                            );
                            if (ok == true) {
                              await state.api.deletePdf(
                                id,
                                s.text('privatePdfRef'),
                              );
                            }
                          }),
                          child: const Text('Kaldır'),
                        ),
                      ],
                    )
                  else
                    TextButton(
                      onPressed: () => openPage(
                        context,
                        PaperAnalysisScreen(workspaceId: id, source: s),
                      ),
                      child: const Text('Analiz et'),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Kaynakça', style: Theme.of(context).textTheme.titleLarge),
          FutureBuilder<LitRecord?>(
            future: repo.document(id),
            builder: (context, d) {
              if (d.hasError) return Text('${d.error}');
              if (!d.hasData) {
                return const Text(
                  'Belge oluşturulduğunda kaynakça burada görünür.',
                );
              }
              return StreamPanel<LitRecord>(
                stream: repo.watch(
                  'citations',
                  field: 'documentId',
                  value: d.data!.id,
                ),
                item: (c) => ListTile(
                  title: Text('[${c.number('sourceNo')}] ${c.text('text')}'),
                ),
              );
            },
          ),
          FutureBuilder<LitRecord?>(
            future: repo.get('workspace_members', '${id}_${repo.uid}'),
            builder: (context, member) {
              final role = member.data?.text('role');
              if (role != 'owner' && role != 'admin')
                return const SizedBox.shrink();
              return TextButton(
                onPressed: () => runAction(context, () async {
                  final doc = await repo.document(id);
                  if (doc == null) throw StateError('Önce belgeyi kaydedin.');
                  if (!context.mounted) return;
                  final fields = await formDialog(context, 'Yayınla', {
                    'Başlık': doc.text('title'),
                    'Açıklama': '',
                    'Görünürlük (public/private)': 'public',
                  });
                  if (fields == null) return;
                  final visibility = fields['Görünürlük (public/private)']!;
                  if (!['public', 'private'].contains(visibility)) {
                    throw StateError('Görünürlük public veya private olmalı.');
                  }
                  await repo.publish(
                    id,
                    doc,
                    fields['Başlık']!,
                    fields['Açıklama']!,
                    visibility,
                  );
                  if (context.mounted)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Yayın oluşturuldu.')),
                    );
                }),
                child: const Text('Çalışmayı yayımla'),
              );
            },
          ),
        ],
      ),
    );
  }
}
