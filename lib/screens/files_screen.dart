import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import '../services/folder.dart';
import '../widgets/app_card.dart';

class FilesScreen extends StatelessWidget {
  const FilesScreen({super.key});

  Future<List<File>> _load() async => (await saveFolder())
      .listSync()
      .whereType<File>()
      .where((f) => !p.basename(f.path).startsWith('incoming.part'))
      .toList();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Received files')),
        body: FutureBuilder(
          future: _load(),
          builder: (_, snap) {
            final files = snap.data;
            if (files == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (files.isEmpty) return const Center(child: Text('No files yet'));
            return ListView(padding: const EdgeInsets.all(18), children: [
              for (final f in files)
                AppCard(
                    child: SelectableText('${p.basename(f.path)}\n${f.path}')),
            ]);
          },
        ),
      );
}
