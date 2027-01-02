import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import '../services/transfer_state.dart';
import '../widgets/file_tile.dart';
import '../widgets/primary_button.dart';
import 'devices_screen.dart';
import 'send_job.dart';

class SendScreen extends StatefulWidget {
  const SendScreen({super.key});
  @override
  State<SendScreen> createState() => _SendState();
}

class _SendState extends State<SendScreen> {
  final List<File> _files = [];

  int get _bytes => _files.fold(0, (sum, f) => sum + f.lengthSync());

  Future<void> _pick() async {
  final files = await FilePicker.pickFiles();
  if (!mounted || files.isEmpty) return;
  setState(() => _files.addAll(
      files.map((f) => f.path).whereType<String>().map(File.new)));
}

  Future<void> _continue() async {
    final target = await Navigator.push<(String, String)>(
      context,
      MaterialPageRoute(builder: (_) => const DevicesScreen()),
    );
    if (target == null || !mounted) return;
    await sendFiles(context, target.$1, target.$2, List.of(_files));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Send Files')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        FileTile(
          'Selected Files',
          '${_files.length} files • ${mb(_bytes)}',
          trailing: TextButton(
            onPressed: () => setState(_files.clear),
            child: const Text('Clear'),
          ),
        ),
        for (final f in _files)
          FileTile(
            p.basename(f.path),
            mb(f.lengthSync()),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _files.remove(f)),
            ),
          ),
        PrimaryButton('Add Files', Icons.add, _pick),
        PrimaryButton(
          'Continue',
          Icons.arrow_forward,
          _files.isEmpty ? null : _continue,
        ),
      ],
    ),
  );
}
