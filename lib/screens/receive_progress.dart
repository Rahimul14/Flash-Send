import 'package:flutter/material.dart';
import '../services/progress.dart';
import '../services/store.dart';
import '../services/transfer_state.dart';
import 'transfer_screen.dart';

/// Shows the transfer screen for each incoming file.
class ReceiveProgress {
  ReceiveProgress(this.onCancel);
  final VoidCallback onCancel;
  final _state = TransferState();
  Progress? _last;
  bool _open = false;

  void update(BuildContext context, Progress p) {
    if (p != _last) {
      _last = p;
      _state.begin(1, p.total);
    }
    _state.show(p);
    if (!_open) {
      _open = true;
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => TransferScreen(_state, onCancel: onCancel)))
          .then((_) => _open = false);
    }
    if (p.status.startsWith('Saved') || p.status == 'Failed') {
      _state.end(error: p.status == 'Failed');
      addHistory(p, sent: false);
    }
  }
}
