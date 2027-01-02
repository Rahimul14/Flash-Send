import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'progress.dart';

late SharedPreferences prefs;

String get deviceName => prefs.getString('name') ?? 'Quick Share Device';
bool get autoAccept => prefs.getBool('auto') ?? false;
List<String> get history => prefs.getStringList('history') ?? [];

Future<void> addHistory(Progress p, {required bool sent}) async {
  final kind = sent ? 'S' : 'R';
  final line = '$kind|${p.status}|${p.total}|${p.name}';
  await prefs.setStringList('history', [line, ...history.take(99)]);
}

final themeMode = ValueNotifier(ThemeMode.system);

ThemeMode savedTheme() =>
    ThemeMode.values[prefs.getInt('theme') ?? ThemeMode.system.index];

Future<void> setTheme(ThemeMode mode) async {
  themeMode.value = mode;
  await prefs.setInt('theme', mode.index);
}
