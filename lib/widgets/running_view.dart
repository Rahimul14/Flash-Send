import 'package:flutter/material.dart';
import '../services/transfer_state.dart';

class RunningView extends StatelessWidget {
  const RunningView(this.s, this.onCancel, {super.key});
  final TransferState s;
  final VoidCallback onCancel;

  Widget _stat(String label, String value) => Expanded(
        child: Card(
          color: Colors.white10,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text('$label\n$value'),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Transferring Files', style: TextStyle(fontSize: 18)),
          const Spacer(),
          const Icon(Icons.bolt, color: Colors.lightBlueAccent, size: 110),
          Text('${(s.fraction * 100).floor()}%',
              style:
                  const TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
          Text('${mb(s.done)} / ${mb(s.total)}'),
          const SizedBox(height: 16),
          LinearProgressIndicator(value: s.fraction, minHeight: 10),
          const SizedBox(height: 16),
          Row(children: [
            _stat('Speed', '${mb(s.speed)}/s'),
            _stat('ETA', clock(s.eta)),
          ]),
          Text(s.current?.name ?? 'Connecting...',
              maxLines: 1, overflow: TextOverflow.ellipsis),
          const Spacer(),
          OutlinedButton(
              onPressed: onCancel,
              child: const Text('Cancel',
                  style: TextStyle(color: Colors.white))),
        ],
      );
}
