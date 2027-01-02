import 'package:flutter/material.dart';

Future<(String, String)?> askTarget(BuildContext context, String? ip) {
  var host = ip ?? '';
  var code = '';
  return showDialog<(String, String)>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Connect'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextFormField(
            initialValue: host,
            decoration: const InputDecoration(labelText: 'Receiver IP'),
            onChanged: (v) => host = v.trim()),
        TextFormField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: '6 digit code'),
            onChanged: (v) => code = v.trim()),
      ]),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
        FilledButton(
            onPressed: () => Navigator.pop(c, (host, code)),
            child: const Text('Send')),
      ],
    ),
  );
}
