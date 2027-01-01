import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/record.dart';
import '../providers/app_state.dart';
import '../widgets/common.dart';
import 'main_shell.dart' show openPage;

class MembersScreen extends StatelessWidget {
  final String workspaceId;
  const MembersScreen({super.key, required this.workspaceId});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Üyeler ve roller')),
      body: PageBody(
        children: [
          FutureBuilder<LitRecord?>(
            future: r.get('workspace_members', '${workspaceId}_${r.uid}'),
            builder: (context, s) {
              if (s.hasError) return Text('${s.error}');
              final role = s.data?.text('role');
              return Column(
                children: [
                  Text('Rolünüz: ${role ?? 'Yükleniyor'}'),
                  if (role == 'owner' || role == 'admin')
                    BusyButton(
                      label: 'Davet et',
                      onPressed: () async {
                        final f = await formDialog(context, 'Üye davet et', {
                          'Kullanıcı UID': '',
                        });
                        if (f == null) return;
                        final to = f.values.first,
                            id = '${workspaceId}_$to',
                            db = r.db;
                        await db.runTransaction((tx) async {
                          final cap = r
                              .col('workspace_capacity')
                              .doc(workspaceId);
                          final old = await tx.get(cap);
                          final used = (old.data()?['used'] as int?) ?? 1;
                          tx.set(cap, {
                            'used': used + 1,
                            'lastInviteId': id,
                            'updatedAt': r.now,
                          });
                          tx.set(r.col('workspace_invitations').doc(id), {
                            'workspaceId': workspaceId,
                            'fromUid': r.uid,
                            'toUid': to,
                            'status': 'pending',
                            'createdAt': r.now,
                          });
                          tx.set(
                            r.col('notifications').doc('workspace_invite_$id'),
                            {
                              'uid': to,
                              'type': 'workspace_invite',
                              'targetId': id,
                              'read': false,
                              'createdAt': r.now,
                            },
                          );
                        });
                      },
                    ),
                  StreamPanel<LitRecord>(
                    stream: r.watch(
                      'workspace_members',
                      field: 'workspaceId',
                      value: workspaceId,
                    ),
                    item: (m) => ListTile(
                      title: Text(m.text('uid')),
                      subtitle: Text(m.text('role')),
                      trailing: role == 'owner' && m.text('role') != 'owner'
                          ? PopupMenuButton<String>(
                              onSelected: (v) => runAction(
                                context,
                                () => r
                                    .col('workspace_members')
                                    .doc(m.id)
                                    .update({'role': v}),
                              ),
                              itemBuilder: (_) => [
                                for (final v in ['admin', 'member', 'viewer'])
                                  PopupMenuItem(value: v, child: Text(v)),
                              ],
                            )
                          : null,
                    ),
                  ),
                ],
              );
            },
          ),
          StreamPanel<LitRecord>(
            stream: r.watch(
              'workspace_invitations',
              field: 'workspaceId',
              value: workspaceId,
            ),
            item: (i) => ListTile(
              title: Text(i.text('toUid')),
              subtitle: Text('Davet · ${i.text('status')}'),
            ),
          ),
        ],
      ),
    );
  }
}

class TasksScreen extends StatelessWidget {
  final String workspaceId;
  const TasksScreen({super.key, required this.workspaceId});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: const Text('Görevler')),
      body: PageBody(
        children: [
          BusyButton(
            label: 'Görev oluştur',
            onPressed: () async {
              final f = await formDialog(context, 'Yeni görev', {
                'Başlık': '',
                'Açıklama': '',
                'Atanan UID': '',
                'Son tarih (YYYY-MM-DD)': '',
              });
              if (f == null) return;
              final due = DateTime.tryParse(f['Son tarih (YYYY-MM-DD)']!);
              if (due == null) throw StateError('Geçerli bir son tarih girin.');
              await r.createTask(
                workspaceId,
                f['Başlık']!,
                f['Açıklama']!,
                f['Atanan UID']!,
                due,
              );
            },
          ),
          StreamPanel<LitRecord>(
            stream: r.watch('tasks', field: 'workspaceId', value: workspaceId),
            item: (t) => InfoCard(
              child: ListTile(
                title: Text(t.text('title')),
                subtitle: Text(
                  '${t.text('status')} · ${t.text('assigneeUid')}',
                ),
                onTap: () => openPage(context, TaskDetail(task: t)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TaskDetail extends StatelessWidget {
  final LitRecord task;
  const TaskDetail({super.key, required this.task});
  @override
  Widget build(BuildContext context) {
    final r = context.read<AppState>().repo;
    return Scaffold(
      appBar: AppBar(title: Text(task.text('title'))),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: r.col('tasks').doc(task.id).snapshots(),
        builder: (context, s) {
          if (!s.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final t = LitRecord.fromDoc(s.data!);
          final status = t.text('status');
          final next = status == 'assigned'
              ? ['accepted', 'rejected']
              : status == 'accepted'
              ? ['completed']
              : <String>[];
          return PageBody(
            children: [
              Text(t.text('description')),
              Text('Durum: $status'),
              if (t.text('assigneeUid') == r.uid)
                for (final v in next)
                  TextButton(
                    onPressed: () =>
                        runAction(context, () => r.changeTask(t, v)),
                    child: Text(
                      {
                        'accepted': 'Kabul et',
                        'rejected': 'Reddet',
                        'completed': 'Tamamla',
                      }[v]!,
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
