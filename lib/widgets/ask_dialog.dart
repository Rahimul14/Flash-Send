import 'package:flutter/material.dart';

Future<bool> askToReceive(BuildContext context, String name, int size) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Accept this file?'),
      content: Text('$name\n${(size / 1048576).toStringAsFixed(1)} MB'),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(c, false), child: const Text('Decline')),
        FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Accept')),
      ],
    ),
  );
  return ok ?? false;
}
