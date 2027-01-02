import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'progress.dart';
import 'reader.dart';
import 'save_file.dart';

class Receiver {
  Receiver({required this.approve, required this.onProgress});
  final Future<bool> Function(String name, int size) approve;
  final void Function(Progress) onProgress;
  final code = '${100000 + Random.secure().nextInt(900000)}';
  ServerSocket? _server;
  Socket? _active;
  int _wrong = 0;

  Future<void> start() async {
    _server = await ServerSocket.bind(InternetAddress.anyIPv4, port);
    _server!.listen(_handle);
  }

  Future<void> _handle(Socket socket) async {
    if (_active != null || _wrong >= 5) return socket.destroy();
    _active = socket;
    Progress? progress;
    try {
      final reader = Reader(socket);
      final header = jsonDecode(
          await reader.line().timeout(const Duration(seconds: 10))) as Map;
      if (header['code'] != code) {
        _wrong++;
        throw const FormatException('Wrong code');
      }
      final name = safeName(header['name'] as String);
      final size = header['size'] as int;
      if (size < 0 || !await approve(name, size)) {
        socket.writeln('NO');
      } else {
        progress = Progress(name, size)..start();
        socket.writeln('OK');
        await saveFile(reader, progress, onProgress);
        socket.writeln('DONE');
        progress.finish('Saved ✓');
      }
      await socket.flush();
    } catch (_) {
      progress?.finish('Failed');
    } finally {
      socket.destroy();
      _active = null;
      if (progress != null) onProgress(progress);
    }
  }

  void cancel() => _active?.destroy();

  Future<void> stop() async {
    _active?.destroy();
    await _server?.close();
  }
}
