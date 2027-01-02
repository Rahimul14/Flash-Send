import 'package:flutter/material.dart';
import '../screens/files_screen.dart';
import '../services/transfer_state.dart';

class DoneView extends StatelessWidget {
  const DoneView(this.s, {super.key});
  final TransferState s;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Spacer(),
          Icon(s.failed ? Icons.error_outline : Icons.check_circle_outline,
              color: s.failed ? Colors.redAccent : Colors.tealAccent,
              size: 130),
          Text(s.failed ? 'Transfer Failed' : 'Transfer Complete!',
              style:
                  const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text('${s.count} files • ${mb(s.total)}'),
          Text('Time: ${clock(s.watch.elapsed.inSeconds)}'),
          const Spacer(),
          FilledButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const FilesScreen())),
              child: const Text('Open Files')),
          OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child:
                  const Text('Done', style: TextStyle(color: Colors.white))),
        ],
      );
}
