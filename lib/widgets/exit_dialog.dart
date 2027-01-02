import 'package:flutter/material.dart';

Future<bool> confirmExit(BuildContext context, {bool busy = false}) async {
  final leave = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(busy ? 'Transfer in Progress' : 'Exit Flash Send?'),
      content: Text(busy
          ? 'A file transfer is currently in progress. Exiting may interrupt '
              'the transfer. Are you sure you want to exit?'
          : 'Are you sure you want to close Flash Send?'),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(busy ? 'Continue Transfer' : 'Cancel')),
        FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(busy ? 'Exit Anyway' : 'Exit')),
      ],
    ),
  );
  return leave ?? false;
}
