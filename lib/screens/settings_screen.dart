import 'package:flutter/material.dart';
import '../services/store.dart';
import '../widgets/app_card.dart';
import '../widgets/location_dialog.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsState();
}

class _SettingsState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          AppCard(
            child: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ButtonSegment(value: ThemeMode.system, label: Text('System')),
              ],
              selected: {themeMode.value},
              onSelectionChanged: (v) async {
                await setTheme(v.first);
                if (mounted) setState(() {});
              },
            ),
          ),
          AppCard(
            child: ListTile(
              title: const Text('Download Location'),
              subtitle: Text(prefs.getString('dir') ?? 'App folder'),
              trailing: const Icon(Icons.folder_open),
              onTap: () async {
                await chooseLocation(context);
                if (mounted) setState(() {});
              },
            ),
          ),
          AppCard(
            child: TextFormField(
              initialValue: deviceName,
              maxLength: 30,
              decoration: const InputDecoration(labelText: 'Device name'),
              onChanged: (v) => prefs.setString('name', v.trim()),
            ),
          ),
          AppCard(
            child: SwitchListTile(
              title: const Text('Auto accept'),
              subtitle: const Text('Accept files when the code matches'),
              value: autoAccept,
              onChanged: (v) async {
                await prefs.setBool('auto', v);
                if (mounted) setState(() {});
              },
            ),
          ),
        ]),
      );
}
