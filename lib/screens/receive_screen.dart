import 'package:flutter/material.dart';
import '../services/discovery.dart';
import '../services/folder.dart';
import '../services/receiver.dart';
import '../services/store.dart';
import '../widgets/ask_dialog.dart';
import '../widgets/session_view.dart';
import 'receive_progress.dart';

class ReceiveScreen extends StatefulWidget {
  const ReceiveScreen({super.key});
  @override
  State<ReceiveScreen> createState() => _ReceiveState();
}

class _ReceiveState extends State<ReceiveScreen> {
  late final Receiver _receiver = Receiver(
      approve: _ask,
      onProgress: (p) {
        if (mounted) _view.update(context, p);
      });
  late final _view = ReceiveProgress(() => _receiver.cancel());
  void Function()? _stopAnnounce;
  String _ip = '';

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      await _receiver.start();
      final stop = await announce(deviceName);
      if (!mounted) return stop();
      _stopAnnounce = stop;
      final ip = await localIp();
      if (mounted) setState(() => _ip = ip);
    } catch (_) {
      if (mounted) setState(() => _ip = 'Could not start');
    }
  }

  Future<bool> _ask(String name, int size) async {
    if (!mounted) return false;
    return autoAccept || await askToReceive(context, name, size);
  }

  @override
  void dispose() {
    _stopAnnounce?.call();
    _receiver.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Receive Files'), actions: const [
          Padding(
              padding: EdgeInsets.all(16),
              child: Icon(Icons.circle, color: Colors.green, size: 14)),
        ]),
        body: SessionView(ip: _ip, code: _receiver.code),
      );
}
