import 'package:flutter/material.dart';
import '../services/folder.dart';
import '../services/location.dart';

Future<void> chooseLocation(BuildContext context) async {
  final options = await storageOptions();
  if (!context.mounted) return;
  var base = options.values.first;
  var name = 'Flash Send';
  var error = '';
  await showDialog<void>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: const Text('Choose Download Location'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            for (final o in options.entries)
              ListTile(
                leading: Icon(base == o.value
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off),
                title: Text(o.key),
                onTap: () => setState(() => base = o.value),
              ),
            TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: 'Folder name'),
                onChanged: (v) => name = v.trim()),
            if (error.isNotEmpty) Text(error),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: const Text('Later')),
          FilledButton(
            onPressed: () async {
              final ok = await useFolder(base, name);
              if (!c.mounted) return;
              if (ok) return Navigator.pop(c);
              setState(() => error = 'Cannot write here. Try another option.');
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    ),
  );
}
