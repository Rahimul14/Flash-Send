import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/exit_dialog.dart';
import '../widgets/location_dialog.dart';
import '../services/store.dart';
import 'history_screen.dart';
import 'home_tab.dart';
import 'send_screen.dart';
import 'settings_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});
  @override
  State<ShellScreen> createState() => _ShellState();
}

class _ShellState extends State<ShellScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && prefs.getString('dir') == null) chooseLocation(context);
    });
  }

  void _open(int i) => setState(() => _index = i);

  Future<void> _back() async {
    if (_index != 0) return _open(0);
    if (await confirmExit(context)) await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _back();
        },
        child: Scaffold(
        body: switch (_index) {
          0 => HomeTab(openTab: _open),
          1 => const SendScreen(),
          2 => const HistoryScreen(),
          _ => const SettingsScreen(),
        },
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _open,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.send), label: 'Send'),
            NavigationDestination(icon: Icon(Icons.history), label: 'History'),
            NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
        ),
      );
}
