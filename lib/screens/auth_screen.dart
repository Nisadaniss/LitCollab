import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/common.dart';

class AuthScreen extends StatefulWidget {
  final bool completeProfile;
  const AuthScreen({super.key, this.completeProfile = false});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  int mode = 0;
  final form = GlobalKey<FormState>();
  final email = TextEditingController(),
      password = TextEditingController(),
      repeat = TextEditingController(),
      name = TextEditingController(),
      university = TextEditingController(),
      department = TextEditingController();
  bool visible = false, terms = false;
  @override
  void initState() {
    super.initState();
    if (widget.completeProfile) mode = 3;
  }

  @override
  void dispose() {
    for (final c in [email, password, repeat, name, university, department]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget field(
    TextEditingController c,
    String label, {
    bool secret = false,
    bool optional = false,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      controller: c,
      obscureText: secret && !visible,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: secret
            ? IconButton(
                onPressed: () => setState(() => visible = !visible),
                icon: Icon(visible ? Icons.visibility_off : Icons.visibility),
              )
            : null,
      ),
      validator: (v) {
        final s = (v ?? '').trim();
        if (!optional && s.isEmpty) return 'Bu alan gerekli.';
        if (c == email && !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(s)) {
          return 'Geçerli e-posta girin.';
        }
        if (c == password &&
            mode == 1 &&
            (s.length < 8 ||
                !RegExp(r'[a-zA-Z]').hasMatch(s) ||
                !RegExp(r'\d').hasMatch(s))) {
          return 'En az 8 karakter, harf ve rakam kullanın.';
        }
        if (c == repeat && v != password.text) return 'Şifreler eşleşmiyor.';
        return null;
      },
    ),
  );
  @override
  Widget build(BuildContext context) {
    final repo = context.read<AppState>().repo;
    final title = [
      'Giriş yap',
      'Hesap oluştur',
      'Şifreyi sıfırla',
      'Profili tamamla',
    ][mode];
    return Scaffold(
      body: SafeArea(
        child: PageBody(
          children: [
            const SizedBox(height: 40),
            const Center(child: Brand(size: 68)),
            const SizedBox(height: 12),
            Text(
              'LitCollab',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            InfoCard(
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    if (mode == 1 || mode == 3) ...[
                      field(name, 'Ad soyad'),
                      field(university, 'Üniversite'),
                      field(department, 'Bölüm'),
                    ],
                    if (mode != 3) field(email, 'E-posta'),
                    if (mode == 0 || mode == 1)
                      field(password, 'Şifre', secret: true),
                    if (mode == 1) ...[
                      field(repeat, 'Şifre tekrar', secret: true),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: terms,
                        onChanged: (v) => setState(() => terms = v ?? false),
                        title: const Text(
                          'Kullanım koşullarını kabul ediyorum',
                        ),
                      ),
                    ],
                    BusyButton(
                      label: title,
                      onPressed: () async {
                        if (!form.currentState!.validate()) return;
                        if (mode == 1 && !terms) {
                          throw StateError('Koşulları onaylayın.');
                        }
                        if (mode == 0) {
                          await repo.auth.signInWithEmailAndPassword(
                            email: email.text.trim(),
                            password: password.text,
                          );
                        }
                        if (mode == 1) {
                          await repo.register(
                            email.text.trim(),
                            password.text,
                            name.text.trim(),
                            university.text.trim(),
                            department.text.trim(),
                          );
                        }
                        if (mode == 3) {
                          await repo.ensureProfile(
                            name.text.trim(),
                            university.text.trim(),
                            department.text.trim(),
                          );
                        }
                        if (mode == 2) {
                          await repo.auth.sendPasswordResetEmail(
                            email: email.text.trim(),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Hesap uygunsa sıfırlama bağlantısı gönderilir.',
                                ),
                              ),
                            );
                            setState(() => mode = 0);
                          }
                        }
                      },
                    ),
                    if (mode == 0) ...[
                      TextButton(
                        onPressed: () => setState(() => mode = 1),
                        child: const Text('Hesap oluştur'),
                      ),
                      TextButton(
                        onPressed: () => setState(() => mode = 2),
                        child: const Text('Şifremi unuttum'),
                      ),
                    ],
                    if (mode == 1 || mode == 2)
                      TextButton(
                        onPressed: () => setState(() => mode = 0),
                        child: const Text('Girişe dön'),
                      ),
                    if (mode == 3)
                      TextButton(
                        onPressed: () async {
                          await repo.auth.signOut();
                        },
                        child: const Text('Çıkış yap'),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
