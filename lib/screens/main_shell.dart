import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../providers/app_state.dart';
import '../services/remote_services.dart';
import '../widgets/common.dart';
import '../widgets/formatted_document.dart';
import 'workspace_screen.dart';
import 'social_screen.dart';
import 'ai_screen.dart';

void openPage(BuildContext context, Widget page) {
  if (page is WorkspaceDetail) {
    context.read<AppState>().rememberWorkspace(page.workspace.id);
  }
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
}

Future<List<LitRecord>> lastWorkspace(AppState state) async {
  final id = state.lastWorkspaceId;
  if (id == null) return [];
  final list = await state.repo.workspaces();
  return list.where((w) => w.id == id).toList();
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [
    HomeScreen(),
    NotificationScreen(),
    DiscoverScreen(),
    WorkspacesScreen(),
    AiScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Row(
        children: [
          const Brand(size: 34),
          const SizedBox(width: 10),
          Text(
            [
              'Ana Sayfa',
              'Bildirimler',
              'Keşfet',
              'Çalışmalar',
              'AI',
              'Profilim',
            ][tab],
          ),
        ],
      ),
    ),
    body: SafeArea(
      child: IndexedStack(index: tab, children: pages),
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: tab,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      onDestinationSelected: (i) => setState(() => tab = i),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          label: 'Ana Sayfa',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_outlined),
          label: 'Bildirimler',
        ),
        NavigationDestination(icon: Icon(Icons.search), label: 'Keşfet'),
        NavigationDestination(
          icon: Icon(Icons.folder_outlined),
          label: 'Çalışmalar',
        ),
        NavigationDestination(
          icon: Icon(Icons.auto_awesome_outlined),
          label: 'AI',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profil',
        ),
      ],
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final repo = context.watch<AppState>().repo;
    return PageBody(
      children: [
        FutureBuilder<List<LitRecord>>(
          future: lastWorkspace(context.read<AppState>()),
          builder: (context, s) {
            final list = s.data ?? [];
            return InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kaldığın yerden devam et',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (s.hasError) Text('Çalışmalar yüklenemedi: ${s.error}'),
                  if (s.connectionState == ConnectionState.waiting)
                    const LinearProgressIndicator(),
                  if (s.hasData) ...[
                    if (list.isEmpty) const Text('Henüz bir çalışman yok.'),
                    for (final w in list.take(1))
                      ListTile(
                        title: Text(w.text('title')),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            openPage(context, WorkspaceDetail(workspace: w)),
                      ),
                  ],
                ],
              ),
            );
          },
        ),
        StreamPanel<LitRecord>(
          stream: repo.watch(
            'publications',
            field: 'visibility',
            value: 'public',
          ),
          empty: 'Henüz herkese açık tarama yok.',
          item: (p) => PublicationCard(record: p),
        ),
      ],
    );
  }
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  Timer? timer;
  int sequence = 0;
  bool loading = false;
  String? error;
  List<Article> articles = [];
  String query = '';
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void changed(String value) {
    timer?.cancel();
    final n = ++sequence;
    query = value.trim();
    if (query.isEmpty) {
      setState(() {
        articles = [];
        loading = false;
        error = null;
      });
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    timer = Timer(const Duration(milliseconds: 550), () async {
      try {
        final result = await context.read<AppState>().arxiv.search(query);
        if (mounted && n == sequence) {
          setState(() {
            articles = result;
            loading = false;
          });
        }
      } catch (e) {
        if (mounted && n == sequence) {
          setState(() {
            error = '$e';
            loading = false;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) => PageBody(
    children: [
      TextField(
        decoration: const InputDecoration(
          labelText: 'Makale ara',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: changed,
      ),
      const SizedBox(height: 16),
      if (loading) const LinearProgressIndicator(),
      if (error != null) ...[
        Text(error!),
        TextButton(
          onPressed: () => changed(query),
          child: const Text('Tekrar dene'),
        ),
      ],
      if (!loading && error == null && query.isNotEmpty && articles.isEmpty)
        const Text('Sonuç bulunamadı.'),
      for (final a in articles)
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(a.title, style: Theme.of(context).textTheme.titleMedium),
              Text('${a.authors} · ${a.year}'),
              Text(a.summary, maxLines: 3, overflow: TextOverflow.ellipsis),
              Wrap(
                children: [
                  TextButton(
                    onPressed: () =>
                        openPage(context, ArticleDetail(article: a)),
                    child: const Text('İncele'),
                  ),
                  TextButton(
                    onPressed: () => runAction(
                      context,
                      () => context.read<AppState>().repo.saveItem(
                        'article',
                        a.id,
                        title: a.title,
                      ),
                    ),
                    child: const Text('Kaydet / kaldır'),
                  ),
                ],
              ),
            ],
          ),
        ),
    ],
  );
}

class ArticleDetail extends StatelessWidget {
  final Article article;
  const ArticleDetail({super.key, required this.article});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Makale okuyucu')),
    body: PageBody(
      children: [
        Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
        Text('${article.authors} · ${article.year}'),
        const SizedBox(height: 18),
        SelectableText(
          article.summary,
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 17,
            height: 1.6,
          ),
        ),
        Text(article.url),
        Wrap(
          children: [
            TextButton(
              onPressed: () => runAction(
                context,
                () => context.read<AppState>().repo.saveItem(
                  'article',
                  article.id,
                  title: article.title,
                ),
              ),
              child: const Text('Kaydet / kaldır'),
            ),
            TextButton(
              onPressed: () =>
                  openPage(context, PaperAnalysisScreen(article: article)),
              child: const Text('Analiz et'),
            ),
            TextButton(
              onPressed: () =>
                  openPage(context, WorkspacesScreen(article: article)),
              child: const Text('Çalışmaya ekle'),
            ),
          ],
        ),
      ],
    ),
  );
}

class PublicationCard extends StatelessWidget {
  final LitRecord record;
  const PublicationCard({super.key, required this.record});
  @override
  Widget build(BuildContext context) => InfoCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          record.text('title'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(record.text('description')),
        Wrap(
          children: [
            TextButton(
              onPressed: () =>
                  openPage(context, PublicationDetail(record: record)),
              child: const Text('İncele'),
            ),
            IconButton(
              tooltip: 'Beğen / geri al',
              onPressed: () => runAction(
                context,
                () => context.read<AppState>().repo.like(record.id),
              ),
              icon: const Icon(Icons.favorite_border),
            ),
            IconButton(
              tooltip: 'Kaydet / kaldır',
              onPressed: () => runAction(
                context,
                () => context.read<AppState>().repo.saveItem(
                  'publication',
                  record.id,
                ),
              ),
              icon: const Icon(Icons.bookmark_border),
            ),
          ],
        ),
      ],
    ),
  );
}

class PublicationDetail extends StatelessWidget {
  final LitRecord record;
  const PublicationDetail({super.key, required this.record});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Yayın detayı')),
    body: PageBody(
      children: [
        Text(
          record.text('title'),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(record.text('description')),
        FormattedDocument(content: record.text('content')),
        const Text('Kaynakça'),
        SelectableText(record.text('bibliography')),
        if (record.text('matrix').isNotEmpty)
          SelectableText(record.text('matrix')),
        CommentsPanel(
          type: 'publication',
          id: record.id,
          author: record.text('authorUid'),
        ),
      ],
    ),
  );
}
