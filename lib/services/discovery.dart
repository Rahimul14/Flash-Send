import 'dart:async';
import 'dart:convert';
import 'dart:io';

const _udpPort = 45873;

/// Announces this receiver once a second. Call the result to stop.
Future<void Function()> announce(String name) async {
  final s = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  s.broadcastEnabled = true;
  final timer = Timer.periodic(const Duration(seconds: 1), (_) {
    try {
      s.send(utf8.encode('QS1|$name'), InternetAddress('255.255.255.255'),
          _udpPort);
    } catch (_) {}
  });
  return () {
    timer.cancel();
    s.close();
  };
}

/// Emits a growing map of IP address to device name.
Stream<Map<String, String>> findDevices() {
  RawDatagramSocket? socket;
  var closed = false;
  final found = <String, String>{};
  late final StreamController<Map<String, String>> out;
  out = StreamController(onListen: () async {
    try {
      final s = await RawDatagramSocket.bind(InternetAddress.anyIPv4, _udpPort);
      if (closed) return s.close();
      socket = s;
      s.listen((_) {
        final d = s.receive();
        if (d == null) return;
        final text = utf8.decode(d.data, allowMalformed: true);
        if (!text.startsWith('QS1|')) return;
        found[d.address.address] = text.substring(4);
        out.add(Map.of(found));
      });
    } catch (e) {
      out.addError(e);
    }
  }, onCancel: () {
    closed = true;
    socket?.close();
  });
  return out.stream;
}
