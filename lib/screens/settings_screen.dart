import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: Icon(Icons.dark_mode, color: theme.colorScheme.primary),
            title: const Text('Dark Mode'),
            trailing: Switch(
              value: theme.brightness == Brightness.dark,
              onChanged: (val) {
                // TODO: Implement theme toggle
              },
            ),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.person, color: theme.colorScheme.primary),
            title: const Text('Account'),
            onTap: () {
              // TODO: Navigate to account settings
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.privacy_tip, color: theme.colorScheme.primary),
            title: const Text('Privacy'),
            onTap: () {
              // TODO: Navigate to privacy settings
            },
          ),
        ],
      ),
    );
  }
}
