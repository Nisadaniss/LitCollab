import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'core/theme.dart';
import 'providers/app_state.dart';
import 'repositories/lit_repository.dart';
import 'services/local_store.dart';
import 'services/remote_services.dart';
import 'screens/auth_screen.dart';
import 'screens/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final auth = FirebaseAuth.instance;
  final client = http.Client();
  final state = AppState(
    LitRepository(FirebaseFirestore.instance, auth),
    ArxivService(client),
    SecureApi(client, auth),
    LocalStore(),
  );
  await state.load();
  runApp(ChangeNotifierProvider.value(value: state, child: const LitApp()));
}

class LitApp extends StatelessWidget {
  const LitApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'LitCollab',
    debugShowCheckedModeBanner: false,
    theme: LitTheme.build(Brightness.light),
    darkTheme: LitTheme.build(Brightness.dark),
    themeMode: context.watch<AppState>().theme,
    home: StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, s) {
        if (s.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (s.data == null) return const AuthScreen();
        final repo = context.read<AppState>().repo;
        return ProfileGate(
          key: ValueKey(s.data!.uid),
          uid: s.data!.uid,
          repo: repo,
        );
      },
    ),
  );
}

// The gate checks the profile after authentication, including interrupted registration.
class ProfileGate extends StatefulWidget {
  final String uid;
  final LitRepository repo;
  const ProfileGate({super.key, required this.uid, required this.repo});
  @override
  State<ProfileGate> createState() => _ProfileGateState();
}

class _ProfileGateState extends State<ProfileGate> {
  late final stream = widget.repo
      .col('user_profiles')
      .doc(widget.uid)
      .snapshots();
  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: stream,
    builder: (context, s) {
      if (s.hasError) {
        return Scaffold(
          body: Center(child: Text('Profil okunamadı: ${s.error}')),
        );
      }
      if (!s.hasData) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      return s.data!.exists
          ? const MainShell()
          : const AuthScreen(completeProfile: true);
    },
  );
}
