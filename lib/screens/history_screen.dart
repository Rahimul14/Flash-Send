import 'package:flutter/material.dart';
import '../services/store.dart';
import '../widgets/history_tile.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryState();
}

class _HistoryState extends State<HistoryScreen> {
  String _filter = '', _query = '';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Transfer History'), actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await prefs.remove('history');
              if (mounted) setState(() {});
            },
          ),
        ]),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          TextField(
            decoration: const InputDecoration(
                hintText: 'Search files', prefixIcon: Icon(Icons.search)),
            onChanged: (v) => setState(() => _query = v.toLowerCase()),
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: '', label: Text('All')),
              ButtonSegment(value: 'S', label: Text('Sent')),
              ButtonSegment(value: 'R', label: Text('Received')),
            ],
            selected: {_filter},
            onSelectionChanged: (v) => setState(() => _filter = v.first),
          ),
          const SizedBox(height: 14),
          for (final line in history)
            if (line.startsWith(_filter) &&
                line.toLowerCase().contains(_query))
              HistoryTile(line),
          if (history.isEmpty)
            const Padding(
                padding: EdgeInsets.all(40),
                child: Text('No transfers yet', textAlign: TextAlign.center)),
        ]),
      );
}
