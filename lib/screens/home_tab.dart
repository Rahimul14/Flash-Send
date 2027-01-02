import 'package:flutter/material.dart';
import '../services/store.dart';
import '../widgets/action_card.dart';
import '../widgets/app_logo.dart';
import '../widgets/history_tile.dart';
import '../widgets/hero_card.dart';
import 'receive_screen.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key, required this.openTab});
  final void Function(int) openTab;

  void _receive(BuildContext context) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => const ReceiveScreen()));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: const Row(children: [
            AppLogo(size: 32),
            SizedBox(width: 10),
            Text('Flash Send'),
          ]),
          actions: [
            IconButton(
                icon: const Icon(Icons.person), onPressed: () => openTab(3)),
          ],
        ),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          const HeroCard(),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(
                child: ActionCard(Icons.send_rounded, 'Send',
                    'Share your files', () => openTab(1))),
            const SizedBox(width: 14),
            Expanded(
                child: ActionCard(Icons.download_rounded, 'Receive',
                    'Get files nearby', () => _receive(context))),
          ]),
          const SizedBox(height: 22),
          Row(children: [
            const Expanded(child: Text('Recent Transfers')),
            TextButton(
                onPressed: () => openTab(2), child: const Text('See All')),
          ]),
          if (history.isEmpty) const Text('No transfers yet'),
          for (final line in history.take(3)) HistoryTile(line),
        ]),
      );
}
