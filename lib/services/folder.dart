import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'store.dart';

Future<Directory> saveFolder() async {
  final chosen = prefs.getString('dir');
  if (chosen != null) {
    try {
      return await Directory(chosen).create(recursive: true);
    } catch (_) {
      // SD card removed or access lost: use the app folder instead.
    }
  }
  final base = Platform.isAndroid
      ? await getExternalStorageDirectory()
      : await getApplicationDocumentsDirectory();
  return Directory('${base!.path}/Flash Send').create(recursive: true);
}

/// Label to base path. SD Card appears only when one is present.
Future<Map<String, String>> storageOptions() async {
  if (!Platform.isAndroid) {
    final dir = await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    return {'Downloads': dir.path};
  }
  final all = await getExternalStorageDirectories() ?? [];
  return {
    'Phone Storage': '/storage/emulated/0/Download',
    if (all.length > 1) 'SD Card': all[1].path,
  };
}

Future<String> localIp() async {
  final list = await NetworkInterface.list(type: InternetAddressType.IPv4);
  final all = [
    for (final i in list)
      for (final a in i.addresses) (i.name, a.address)
  ];
  if (all.isEmpty) return 'No network';
  return all
      .firstWhere((e) => e.$1.startsWith(RegExp('wlan|ap|en|Wi')),
          orElse: () => all.first)
      .$2;
}
