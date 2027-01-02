import 'dart:io';
import 'package:flutter/material.dart';
import '../services/discovery.dart';
import '../widgets/code_dialog.dart';
import '../widgets/primary_button.dart';
import '../widgets/radar.dart';
import 'scan_screen.dart';

/// Returns (ip, code) of the chosen receiver.
class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});
  @override
  State<DevicesScreen> createState() => _DevicesState();
}

class _DevicesState extends State<DevicesScreen> {
  var _devices = findDevices();

  Future<void> _choose([String? ip]) async {
    final target = await askTarget(context, ip);
    if (target != null && mounted) Navigator.pop(context, target);
  }

  Future<void> _scan() async {
    final text = await Navigator.push<String>(
        context, MaterialPageRoute(builder: (_) => const ScanScreen()));
    final parts = text?.split('|');
    if (parts != null && parts.length == 2 && mounted) {
      Navigator.pop(context, (parts[0], parts[1]));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Nearby Devices'), actions: [
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() => _devices = findDevices())),
        ]),
        body: StreamBuilder(
          key: ObjectKey(_devices),
          stream: _devices,
          builder: (_, snap) =>
              ListView(padding: const EdgeInsets.all(18), children: [
            Radar(
              devices: snap.data ?? const <String, String>{},
              onTap: _choose,
            ),
            const Text(
                'Discovering devices...\nKeep both devices on the same network',
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            if (!Platform.isWindows)
              PrimaryButton('Scan QR', Icons.qr_code_scanner, _scan),
            PrimaryButton('Enter IP', Icons.keyboard, _choose),
          ]),
        ),
      );
}
