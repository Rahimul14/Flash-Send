import 'dart:io';
import 'package:flutter/material.dart';
import '../services/sender.dart';
import '../services/store.dart';
import '../services/transfer_state.dart';
import 'transfer_screen.dart';

/// Opens the transfer screen and sends the files one by one.
Future<void> sendFiles(
    BuildContext context, String ip, String code, List<File> files) async {
  final sender = Sender();
  final state = TransferState()
    ..begin(files.length, files.fold(0, (sum, f) => sum + f.lengthSync()));
  Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => TransferScreen(state, onCancel: sender.cancel)));
  try {
    for (final file in files) {
      if (state.failed) return;
      await sender.send(ip, code, file, (p) {
        state.show(p);
        if (p.status.startsWith('Sent') || p.status.startsWith('Failed')) {
          addHistory(p, sent: true);
        }
      });
    }
    state.end();
  } catch (_) {
    state.end(error: true);
  }
}
