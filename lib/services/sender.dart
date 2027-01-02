import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'progress.dart';
import 'reader.dart';

class Sender {
  Socket? _socket;
  bool _cancelled = false; // One Sender per transfer job.
  Completer<void> _stop = Completer<void>();

  Future<void> send(String host, String code, File file,
      void Function(Progress) onProgress) async {
    final progress = Progress(p.basename(file.path), await file.length());
    _stop = Completer<void>();
    _stop.future.ignore();
    if (_cancelled) _stop.completeError(const FormatException('Cancelled'));
    onProgress(progress);
    try {
      // Cancel must end the wait even if the socket never answers.
      await Future.any([
        _transfer(host, code, file, progress, onProgress),
        _stop.future,
      ]);
      progress.finish('Sent ✓');
    } catch (_) {
      progress.finish('Failed. Check IP, code and Wi-Fi.');
      rethrow;
    } finally {
      _socket?.destroy();
      onProgress(progress);
    }
  }

  Future<void> _transfer(String host, String code, File file,
      Progress progress, void Function(Progress) onProgress) async {
    final stop = _stop;
    final socket = _socket = await Socket.connect(host, port,
        timeout: const Duration(seconds: 10));
    if (stop.isCompleted) return socket.destroy();
    final reader = Reader(socket);
    socket.writeln(jsonEncode(
        {'name': progress.name, 'size': progress.total, 'code': code}));
    if (await reader.line() != 'OK') throw const FormatException('Rejected');

    late Digest digest;
    final hasher = sha256.startChunkedConversion(
        ChunkedConversionSink.withCallback((d) => digest = d.single));
    progress.start();
    await for (final chunk in file.openRead()) {
      if (stop.isCompleted) return;
      hasher.add(chunk);
      socket.add(chunk);
      await socket.flush(); // Keeps memory low on slow networks.
      if (progress.add(chunk.length)) onProgress(progress);
    }
    hasher.close();
    socket.writeln(digest);
    await socket.flush();
    if (await reader.line() != 'DONE') {
      throw const FormatException('Verification failed');
    }
  }

  void cancel() {
    _cancelled = true;
    _stop.future.ignore();
    if (!_stop.isCompleted) {
      _stop.completeError(const FormatException('Cancelled'));
    }
    _socket?.destroy();
  }
}
