import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../providers/app_state.dart';
import '../widgets/common.dart';
import 'main_shell.dart' show openPage, PublicationDetail;
import 'workspace_management.dart';
import 'document_editor.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return PageBody(
      children: [
        StreamPanel<LitRecord>(
          stream: r.watch('notifications', field: 'uid', value: r.uid),
          empty: 'Bildirim yok.',
          item: (n) => InfoCard(
            child: ListTile(
              leading: Icon(
                n.data['read'] == true
                    ? Icons.notifications_none
                    : Icons.notifications_active,
              ),
              title: Text(
                {
                      'task': 'Görev',
                      'workspace_invite': 'Çalışma daveti',
                      'friend_request': 'Arkadaşlık isteği',
                      'comment': 'Yorum',
                    }[n.text('type')] ??
                    'Bildirim',
              ),
              subtitle: Text(n.text('targetId')),
              onTap: () => runAction(context, () async {
                await r.col('notifications').doc(n.id).update({'read': true});
                if (!context.mounted) return;
                if (n.text('type') == 'workspace_invite') {
                  openPage(context, const InvitationsScreen());
                }
                if (n.text('type') == 'friend_request') {
                  openPage(context, const FriendsScreen());
                }
                if (n.text('type') == 'comment') {
                  final comment = await r.get('comments', n.text('targetId'));
                  if (comment == null || !context.mounted) return;
                  final type = comment.text('targetType'),
                      target = comment.text('targetId');
                  if (type == 'publication') {
                    final publication = await r.get('publications', target);
                    if (publication != null && context.mounted)
                      openPage(context, PublicationDetail(record: publication));
                  } else if (type == 'task') {
                    final task = await r.get('tasks', target);
                    if (task != null && context.mounted)
                      openPage(context, TaskDetail(task: task));
                  } else if (type == 'document') {
                    final doc = await r.get('workspace_documents', target);
                    if (doc != null && context.mounted)
                      openPage(
                        context,
                        DocumentEditor(workspaceId: doc.text('workspaceId')),
                      );
                  }
                }
                if (n.text('type') == 'task') {
                  final event = await r.get(
                    'task_assignments',
                    n.text('targetId'),
                  );
                  if (event != null) {
                    final task = await r.get('tasks', event.text('taskId'));
                    if (context.mounted && task != null) {
                      openPage(context, TaskDetail(task: task));
                    }
                  }
                }
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final a = context.watch<AppState>(), r = a.repo;
    return PageBody(
      children: [
        StreamBuilder(
          stream: r.col('user_profiles').doc(r.uid).snapshots(),
          builder: (context, s) {
            final p = s.data?.data();
            return InfoCard(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(p?['displayName']?.toString() ?? 'Profilim'),
                subtitle: Text(
                  '${p?['university'] ?? ''} · ${p?['department'] ?? ''}',
                ),
              ),
            );
          },
        ),
        AssignedTasks(),
        for (final item in [
          ('Arkadaşlarım', Icons.people_outline, const FriendsScreen()),
          ('Davetlerim', Icons.mail_outline, const InvitationsScreen()),
          ('Kaydedilenler', Icons.bookmark_outline, const SavedScreen()),
          (
            'Paylaşımlarım',
            Icons.article_outlined,
            const MyPublicationsScreen(),
          ),
          ('Hesap ayarları', Icons.settings_outlined, const SettingsScreen()),
          (
            'Üyelik ve Premium',
            Icons.workspace_premium_outlined,
            const PremiumScreen(),
          ),
          ('Yardım', Icons.help_outline, const HelpScreen()),
        ])
          InfoCard(
            child: ListTile(
              leading: Icon(item.$2),
              title: Text(item.$1),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => openPage(context, item.$3),
            ),
          ),
        OutlinedButton(
          onPressed: () => runAction(context, r.auth.signOut),
          child: const Text('Çıkış yap'),
        ),
      ],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final a = context.watch<AppState>(), r = a.repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Hesap ayarları')),
      body: PageBody(
        children: [
          SwitchListTile(
            title: const Text('Koyu tema'),
            value: a.theme == ThemeMode.dark,
            onChanged: (v) => runAction(context, () => a.setDark(v)),
          ),
          FutureBuilder<LitRecord?>(
            future: r.get('user_profiles', r.uid),
            builder: (context, s) => TextButton(
              onPressed: s.data == null
                  ? null
                  : () => runAction(context, () async {
                      final p = s.data!;
                      final f = await formDialog(context, 'Profili düzenle', {
                        'Ad soyad': p.text('displayName'),
                        'Üniversite': p.text('university'),
                        'Bölüm': p.text('department'),
                        'Hakkımda': p.text('bio'),
                        'Görünürlük (public/private)': p.text('visibility'),
                      });
                      if (f != null) {
                        await r.updateProfile(
                          f['Ad soyad']!,
                          f['Üniversite']!,
                          f['Bölüm']!,
                          f['Hakkımda']!,
                          f['Görünürlük (public/private)']!,
                        );
                      }
                    }),
              child: const Text('Profili düzenle'),
            ),
          ),
        ],
      ),
    );
  }
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Kaydedilenler')),
      body: PageBody(
        children: [
          StreamPanel<LitRecord>(
            stream: r.watch('saved_items', field: 'uid', value: r.uid),
            item: (s) => ListTile(
              title: Text(s.text('articleTitle', s.text('itemId'))),
              subtitle: Text(s.text('itemType')),
              onTap: () => runAction(context, () async {
                if (s.text('itemType') == 'publication') {
                  final p = await r.get('publications', s.text('itemId'));
                  if (context.mounted && p != null) {
                    openPage(context, PublicationDetail(record: p));
                  }
                } else {
                  await showDialog<void>(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: Text(s.text('articleTitle')),
                      content: SelectableText(s.text('articleUrl')),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(c),
                          child: const Text('Kapat'),
                        ),
                      ],
                    ),
                  );
                }
              }),
              trailing: IconButton(
                icon: const Icon(Icons.bookmark_remove),
                onPressed: () => runAction(
                  context,
                  () => r.saveItem(s.text('itemType'), s.text('itemId')),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Arkadaşlarım')),
      body: PageBody(
        children: [
          TextButton(
            onPressed: () => openPage(context, const PeopleFinder()),
            child: const Text('Arkadaş bul'),
          ),
          BusyButton(
            label: 'Kullanıcı UID ile istek gönder',
            onPressed: () async {
              final f = await formDialog(context, 'Arkadaşlık isteği', {
                'Kullanıcı UID': '',
              });
              if (f == null) return;
              final to = f.values.first,
                  id = pairKey(r.uid, to),
                  b = r.db.batch();
              b.set(r.col('friend_requests').doc(id), {
                'fromUid': r.uid,
                'toUid': to,
                'status': 'pending',
                'createdAt': r.now,
              });
              b.set(r.col('notifications').doc('friend_request_$id'), {
                'uid': to,
                'type': 'friend_request',
                'targetId': id,
                'read': false,
                'createdAt': r.now,
              });
              await b.commit();
            },
          ),
          for (final field in ['uidA', 'uidB'])
            StreamPanel<LitRecord>(
              stream: r.watch('friendships', field: field, value: r.uid),
              item: (f) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(f.text(field == 'uidA' ? 'uidB' : 'uidA')),
              ),
            ),
          for (final field in ['toUid', 'fromUid'])
            StreamPanel<LitRecord>(
              stream: r.watch('friend_requests', field: field, value: r.uid),
              item: (f) => ListTile(
                title: Text('${f.text('fromUid')} → ${f.text('toUid')}'),
                subtitle: Text(f.text('status')),
                trailing: f.text('status') == 'pending'
                    ? PopupMenuButton<String>(
                        itemBuilder: (_) => [
                          for (final v
                              in (field == 'toUid'
                                  ? ['accepted', 'rejected']
                                  : ['cancelled']))
                            PopupMenuItem(value: v, child: Text(v)),
                        ],
                        onSelected: (v) => runAction(context, () async {
                          final b = r.db.batch();
                          b.update(r.col('friend_requests').doc(f.id), {
                            'status': v,
                          });
                          if (v == 'accepted') {
                            final a = [f.text('fromUid'), f.text('toUid')]
                              ..sort();
                            b.set(r.col('friendships').doc(f.id), {
                              'uidA': a[0],
                              'uidB': a[1],
                              'createdAt': r.now,
                            });
                          }
                          await b.commit();
                        }),
                      )
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

class InvitationsScreen extends StatelessWidget {
  const InvitationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Çalışma davetleri')),
      body: PageBody(
        children: [
          StreamPanel<LitRecord>(
            stream: r.watch(
              'workspace_invitations',
              field: 'toUid',
              value: r.uid,
            ),
            item: (i) => InfoCard(
              child: Column(
                children: [
                  Text('${i.text('workspaceId')} · ${i.text('status')}'),
                  if (i.text('status') == 'pending')
                    Wrap(
                      children: [
                        for (final accept in [true, false])
                          TextButton(
                            onPressed: () => runAction(context, () async {
                              final b = r.db.batch();
                              b.update(
                                r.col('workspace_invitations').doc(i.id),
                                {'status': accept ? 'accepted' : 'rejected'},
                              );
                              if (accept) {
                                b.set(r.col('workspace_members').doc(i.id), {
                                  'workspaceId': i.text('workspaceId'),
                                  'uid': r.uid,
                                  'role': 'member',
                                  'joinedAt': r.now,
                                });
                              } else {
                                b.update(
                                  r
                                      .col('workspace_capacity')
                                      .doc(i.text('workspaceId')),
                                  {
                                    'used': FieldValue.increment(-1),
                                    'lastInviteId': i.id,
                                    'updatedAt': r.now,
                                  },
                                );
                              }
                              await b.commit();
                            }),
                            child: Text(accept ? 'Kabul et' : 'Reddet'),
                          ),
                      ],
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

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Üyelik ve Premium')),
    body: PageBody(
      children: [
        const InfoCard(child: Text('Free · 4 aktif PDF · günlük 5 AI işlemi')),
        const InfoCard(
          child: Text(
            'Premium · sınırsız PDF · günlük 50 AI işlemi · sürüm geçmişi',
          ),
        ),
        const Text(
          'Ödeme akışı sunum amaçlıdır. Gerçek üyelik planı sunucu tarafından yönetilir.',
        ),
        FilledButton(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (c) => AlertDialog(
              title: const Text('Premium ödeme simülasyonu'),
              content: const Text(
                'Gerçek ödeme alınmaz. İşlem tamamlandığında üyelik ekranına dönülür.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(c),
                  child: const Text('Vazgeç'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(c);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ödeme simülasyonu tamamlandı.'),
                      ),
                    );
                  },
                  child: const Text('Simülasyonu tamamla'),
                ),
              ],
            ),
          ),
          child: const Text('Ödeme simülasyonu'),
        ),
      ],
    ),
  );
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Yardım')),
    body: PageBody(
      children: [
        const Text(
          'Çalışmalar bölümünden belge oluşturabilir, kaynak ekleyebilir ve PDF yükleyebilirsiniz. AI yanıtları için yerel AI servisi çalışmalıdır.',
        ),
        BusyButton(
          label: 'Geri bildirim gönder',
          onPressed: () async {
            final f = await formDialog(context, 'Geri bildirim', {
              'Konu': '',
              'Mesaj': '',
            });
            if (f != null && context.mounted) {
              await context.read<AppState>().repo.feedback(
                f['Konu']!,
                f['Mesaj']!,
              );
              if (context.mounted)
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Gönderildi.')));
            }
          },
        ),
      ],
    ),
  );
}

class AssignedTasks extends StatelessWidget {
  const AssignedTasks({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return StreamBuilder<List<LitRecord>>(
      stream: r.memberships(),
      builder: (context, s) {
        if (s.hasError) return Text('Görevler yüklenemedi: ${s.error}');
        if (!s.hasData) return const LinearProgressIndicator();
        return Column(
          children: [
            for (final m in s.data!)
              StreamPanel<LitRecord>(
                stream: r
                    .watch(
                      'tasks',
                      field: 'workspaceId',
                      value: m.text('workspaceId'),
                    )
                    .map(
                      (tasks) => tasks
                          .where((t) => t.text('assigneeUid') == r.uid)
                          .toList(),
                    ),
                empty: 'Bu alanda sana atanan görev yok.',
                item: (t) => ListTile(
                  title: Text(t.text('title')),
                  subtitle: Text(t.text('status')),
                  onTap: () => openPage(context, TaskDetail(task: t)),
                ),
              ),
          ],
        );
      },
    );
  }
}

class MyPublicationsScreen extends StatelessWidget {
  const MyPublicationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Paylaşımlarım')),
      body: PageBody(
        children: [
          StreamPanel<LitRecord>(
            stream: r.watch('publications', field: 'authorUid', value: r.uid),
            item: (p) => InfoCard(
              child: Column(
                children: [
                  ListTile(
                    title: Text(p.text('title')),
                    subtitle: Text(p.text('visibility')),
                    onTap: () =>
                        openPage(context, PublicationDetail(record: p)),
                  ),
                  Wrap(
                    children: [
                      TextButton(
                        onPressed: () => runAction(context, () async {
                          final f = await formDialog(
                            context,
                            'Yayını düzenle',
                            {
                              'Başlık': p.text('title'),
                              'Açıklama': p.text('description'),
                            },
                          );
                          if (f != null)
                            await r.col('publications').doc(p.id).update({
                              'title': f['Başlık'],
                              'description': f['Açıklama'],
                            });
                        }),
                        child: const Text('Düzenle'),
                      ),
                      TextButton(
                        onPressed: () => runAction(context, () async {
                          final next = p.text('visibility') == 'public'
                              ? 'private'
                              : 'public';
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: const Text('Görünürlüğü değiştir?'),
                              content: Text('Yeni görünürlük: $next'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(c, false),
                                  child: const Text('Vazgeç'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(c, true),
                                  child: const Text('Onayla'),
                                ),
                              ],
                            ),
                          );
                          if (ok == true)
                            await r.col('publications').doc(p.id).update({
                              'visibility': next,
                            });
                        }),
                        child: const Text('Görünürlük'),
                      ),
                      TextButton(
                        onPressed: () => runAction(context, () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: const Text('Yayından kaldırılsın mı?'),
                              content: const Text('Kaynak çalışma korunur.'),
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
                          if (ok == true)
                            await r.col('publications').doc(p.id).delete();
                        }),
                        child: const Text('Yayından kaldır'),
                      ),
                    ],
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

class CommentsPanel extends StatelessWidget {
  final String type, id, author;
  const CommentsPanel({
    super.key,
    required this.type,
    required this.id,
    required this.author,
  });
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    Future<void> add([LitRecord? parent]) async {
      final f = await formDialog(
        context,
        parent == null ? 'Yorum ekle' : 'Yanıtla',
        {'Yorum': ''},
      );
      if (f == null) return;
      final ref = r.col('comments').doc(), b = r.db.batch();
      b.set(ref, {
        'targetType': type,
        'targetId': id,
        'authorUid': r.uid,
        'anchorText': '',
        'parentId': parent?.id ?? '',
        'body': f['Yorum'],
        'createdAt': r.now,
      });
      final recipient = parent?.text('authorUid') ?? author;
      if (recipient.isNotEmpty && recipient != r.uid) {
        b.set(r.col('notifications').doc('comment_${ref.id}'), {
          'uid': recipient,
          'type': 'comment',
          'targetId': ref.id,
          'read': false,
          'createdAt': r.now,
        });
      }
      await b.commit();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Yorumlar', style: Theme.of(context).textTheme.titleLarge),
        TextButton(
          onPressed: () => runAction(context, () => add()),
          child: const Text('Yorum ekle'),
        ),
        StreamBuilder<List<LitRecord>>(
          stream: r
              .col('comments')
              .where('targetType', isEqualTo: type)
              .where('targetId', isEqualTo: id)
              .snapshots()
              .map((s) => s.docs.map(LitRecord.fromDoc).toList()),
          builder: (context, s) {
            if (s.hasError) return Text('Yorumlar yüklenemedi: ${s.error}');
            if (!s.hasData) return const LinearProgressIndicator();
            return Column(
              children: [
                for (final c in s.data!)
                  ListTile(
                    title: Text(c.text('body')),
                    subtitle: Text(c.text('authorUid')),
                    trailing: TextButton(
                      onPressed: () => runAction(context, () => add(c)),
                      child: const Text('Yanıtla'),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class PeopleFinder extends StatefulWidget {
  const PeopleFinder({super.key});
  @override
  State<PeopleFinder> createState() => _PeopleFinderState();
}

class _PeopleFinderState extends State<PeopleFinder> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Kişi bul')),
      body: PageBody(
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Ad veya bölüm ara'),
            onChanged: (v) => setState(() => query = v.toLowerCase().trim()),
          ),
          StreamPanel<LitRecord>(
            stream: r
                .watch('user_profiles', field: 'visibility', value: 'public')
                .map(
                  (list) => list
                      .where(
                        (p) =>
                            p.id != r.uid &&
                            ('${p.text('displayName')} ${p.text('department')}')
                                .toLowerCase()
                                .contains(query),
                      )
                      .toList(),
                ),
            item: (p) => InfoCard(
              child: Column(
                children: [
                  ListTile(
                    title: Text(p.text('displayName')),
                    subtitle: Text(p.text('department')),
                  ),
                  Wrap(
                    children: [
                      TextButton(
                        onPressed: () => runAction(context, () async {
                          final id = pairKey(r.uid, p.id), b = r.db.batch();
                          b.set(r.col('friend_requests').doc(id), {
                            'fromUid': r.uid,
                            'toUid': p.id,
                            'status': 'pending',
                            'createdAt': r.now,
                          });
                          b.set(
                            r.col('notifications').doc('friend_request_$id'),
                            {
                              'uid': p.id,
                              'type': 'friend_request',
                              'targetId': id,
                              'read': false,
                              'createdAt': r.now,
                            },
                          );
                          await b.commit();
                        }),
                        child: const Text('Arkadaş ekle'),
                      ),
                      TextButton(
                        onPressed: () => runAction(context, () async {
                          await r
                              .col('follows')
                              .doc('${r.uid.length}_${r.uid}_${p.id}')
                              .set({
                                'followerUid': r.uid,
                                'followedUid': p.id,
                                'createdAt': r.now,
                              });
                        }),
                        child: const Text('Takip et'),
                      ),
                    ],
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
