import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

const port = 45872;

/// Reads text lines and raw bytes from one socket stream.
class Reader {
  Reader(Stream<Uint8List> stream) : _it = StreamIterator(stream);
  final StreamIterator<Uint8List> _it;
  Uint8List _buf = Uint8List(0);
  int _pos = 0;

  Future<void> _fill() async {
    while (_pos >= _buf.length) {
      if (!await _it.moveNext().timeout(const Duration(minutes: 2))) {
        throw const FormatException('Connection closed');
      }
      _buf = _it.current;
      _pos = 0;
    }
  }

  Future<String> line() async {
    final bytes = <int>[];
    while (true) {
      await _fill();
      final b = _buf[_pos++];
      if (b == 10) return utf8.decode(bytes);
      bytes.add(b);
      if (bytes.length > 8192) throw const FormatException('Header too big');
    }
  }

  Future<Uint8List> chunk(int maximum) async {
    await _fill();
    final end = min(_pos + maximum, _buf.length);
    final out = Uint8List.sublistView(_buf, _pos, end);
    _pos = end;
    return out;
  }
}
