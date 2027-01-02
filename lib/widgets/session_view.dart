import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/theme.dart';
import '../services/store.dart';
import 'app_card.dart';
import 'primary_button.dart';

class SessionView extends StatefulWidget {
  const SessionView({super.key, required this.ip, required this.code});
  final String ip, code;
  @override
  State<SessionView> createState() => _SessionState();
}

class _SessionState extends State<SessionView> {
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(18), children: [
        if (widget.ip.startsWith(RegExp(r'\d')))
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: blue, width: 3),
                  borderRadius: BorderRadius.circular(20)),
              child:
                  QrImageView(data: '${widget.ip}|${widget.code}', size: 210),
            ),
          ),
        const SizedBox(height: 14),
        Text(
            'Receiving Session Active\nIP: ${widget.ip}\nCode: ${widget.code}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, height: 1.6)),
        const SizedBox(height: 14),
        AppCard(
          child: SwitchListTile(
            title: const Text('Auto Accept'),
            value: autoAccept,
            onChanged: (v) async {
              await prefs.setBool('auto', v);
              if (mounted) setState(() {});
            },
          ),
        ),
        PrimaryButton(
            'Stop Session', Icons.stop, () => Navigator.pop(context)),
      ]);
}
