import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../repositories/lit_repository.dart';
import '../services/local_store.dart';
import '../services/remote_services.dart';

class AppState extends ChangeNotifier {
  final LitRepository repo;
  final ArxivService arxiv;
  final SecureApi api;
  final LocalStore local;
  ThemeMode theme = ThemeMode.light;
  String? lastWorkspaceId;
  AppState(this.repo, this.arxiv, this.api, this.local);
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    lastWorkspaceId = prefs.getString('lastWorkspace');
    theme = prefs.getBool('dark') == true ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> rememberWorkspace(String id) async {
    lastWorkspaceId = id;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastWorkspace', id);
  }

  Future<void> setDark(bool dark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark', dark);
    theme = dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
