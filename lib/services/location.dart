import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'save_file.dart';
import 'store.dart';

/// Creates the folder, checks that it is writable, then remembers it.
Future<bool> useFolder(String base, String name) async {
  final path = '$base/${safeName(name.isEmpty ? 'Flash Send' : name)}';
  Future<bool> writable() async {
    try {
      await Directory(path).create(recursive: true);
      final test = File('$path/write_test_${DateTime.now().microsecondsSinceEpoch}');
      await test.writeAsString('ok');
      await test.delete();
      return true;
    } catch (_) {
      return false;
    }
  }

  var ok = await writable();
  if (!ok && Platform.isAndroid) {
    await Permission.storage.request(); // Needed on Android 10 and older.
    ok = await writable();
  }
  if (ok) await prefs.setString('dir', path);
  return ok;
}
