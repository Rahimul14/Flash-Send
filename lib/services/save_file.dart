import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'folder.dart';
import 'progress.dart';
import 'reader.dart';

/// Removes path characters and keeps the name within 200 UTF-8 bytes.
String safeName(String input) {
  var name = input.replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '_');
  while (utf8.encode(name).length > 200) {
    name = String.fromCharCodes(name.runes.skip(1));
  }
  return name.replaceAll('.', '').isEmpty ? 'file' : name;
}

Future<void> saveFile(Reader reader, Progress progress,
    void Function(Progress) onProgress) async {
  final dir = await saveFolder();
  final part = File(p.join(dir.path, 'incoming.part'));
  final out = await part.open(mode: FileMode.write);
  late Digest digest;
  final hasher = sha256.startChunkedConversion(
      ChunkedConversionSink.withCallback((d) => digest = d.single));
  try {
    while (progress.done < progress.total) {
      final chunk = await reader.chunk(progress.total - progress.done);
      await out.writeFrom(chunk);
      hasher.add(chunk);
      if (progress.add(chunk.length)) onProgress(progress);
    }
    await out.close();
    hasher.close();
    if (await reader.line() != digest.toString()) {
      throw const FormatException('Corrupted file');
    }
    var target = File(p.join(dir.path, progress.name));
    for (var i = 1; await target.exists(); i++) {
      target = File(p.join(dir.path, '($i) ${progress.name}'));
    }
    await part.rename(target.path);
  } catch (_) {
    try {
      await out.close();
    } catch (_) {}
    if (await part.exists()) await part.delete();
    rethrow;
  }
}
