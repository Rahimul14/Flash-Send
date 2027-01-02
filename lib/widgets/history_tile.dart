import 'package:flutter/material.dart';
import '../services/transfer_state.dart';
import 'file_tile.dart';

class HistoryTile extends StatelessWidget {
  const HistoryTile(this.line, {super.key});
  final String line;

  @override
  Widget build(BuildContext context) {
    final x = line.split('|');
    final ok = !x[1].startsWith('Failed');
    final kind = x[0] == 'S' ? 'Sent' : 'Received';
    return FileTile(
      x.sublist(3).join('|'),
      '$kind • ${mb(int.parse(x[2]))}',
      trailing: Icon(ok ? Icons.check_circle : Icons.error,
          color: ok ? Colors.green : Colors.red),
    );
  }
}
