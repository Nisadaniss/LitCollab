import 'package:flutter/material.dart';

class Brand extends StatelessWidget {
  final double size;
  const Brand({super.key, this.size = 44});
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xffb83a4b),
      borderRadius: BorderRadius.circular(size * .27),
    ),
    child: Text(
      'L',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: size * .62,
      ),
    ),
  );
}

void showError(BuildContext context, Object error) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(error.toString().replaceFirst('Bad state: ', ''))),
  );
}

Future<void> runAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
  } catch (e) {
    if (context.mounted) showError(context, e);
  }
}

class BusyButton extends StatefulWidget {
  final String label;
  final Future<void> Function() onPressed;
  const BusyButton({super.key, required this.label, required this.onPressed});
  @override
  State<BusyButton> createState() => _BusyButtonState();
}

class _BusyButtonState extends State<BusyButton> {
  bool busy = false;
  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: busy
        ? null
        : () async {
            setState(() => busy = true);
            try {
              await widget.onPressed();
            } catch (e) {
              if (context.mounted) showError(context, e);
            } finally {
              if (mounted) setState(() => busy = false);
            }
          },
    child: busy
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Text(widget.label),
  );
}

class PageBody extends StatelessWidget {
  final List<Widget> children;
  const PageBody({super.key, required this.children});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(18),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

class InfoCard extends StatelessWidget {
  final Widget child;
  const InfoCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

class StreamPanel<T> extends StatelessWidget {
  final Stream<List<T>> stream;
  final Widget Function(T) item;
  final String empty;
  const StreamPanel({
    super.key,
    required this.stream,
    required this.item,
    this.empty = 'Henüz kayıt yok.',
  });
  @override
  Widget build(BuildContext context) => StreamBuilder<List<T>>(
    stream: stream,
    builder: (context, s) {
      if (s.hasError) return Text('Veri yüklenemedi: ${s.error}');
      if (!s.hasData) return const Center(child: CircularProgressIndicator());
      if (s.data!.isEmpty) {
        return Padding(padding: const EdgeInsets.all(16), child: Text(empty));
      }
      return Column(children: s.data!.map(item).toList());
    },
  );
}

Future<Map<String, String>?> formDialog(
  BuildContext context,
  String title,
  Map<String, String> fields,
) async {
  final controllers = {
    for (final e in fields.entries) e.key: TextEditingController(text: e.value),
  };
  final key = GlobalKey<FormState>();
  final result = await showDialog<Map<String, String>>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Form(
        key: key,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final e in controllers.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextFormField(
                    controller: e.value,
                    decoration: InputDecoration(labelText: e.key),
                    validator: (v) =>
                        fields.keys.first == e.key && (v ?? '').trim().isEmpty
                        ? 'Bu alan gerekli.'
                        : null,
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          onPressed: () {
            if (key.currentState!.validate()) {
              Navigator.pop(context, {
                for (final e in controllers.entries) e.key: e.value.text.trim(),
              });
            }
          },
          child: const Text('Onayla'),
        ),
      ],
    ),
  );
  for (final c in controllers.values) {
    c.dispose();
  }
  return result;
}
