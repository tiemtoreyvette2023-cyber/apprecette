import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkTheme;
  final bool isFrenchLanguage;
  final Function(bool) onToggleTheme;
  final Function(bool) onToggleLanguage;

  const SettingsPage({
    super.key,
    required this.isDarkTheme,
    required this.isFrenchLanguage,
    required this.onToggleTheme,
    required this.onToggleLanguage,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _darkTheme;
  late bool _frenchLanguage;

  @override
  void initState() {
    super.initState();
    _darkTheme = widget.isDarkTheme;
    _frenchLanguage = widget.isFrenchLanguage;
  }

  void _handleThemeToggle(bool val) {
    setState(() => _darkTheme = val);
    widget.onToggleTheme(val);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_frenchLanguage ? "Paramètres" : "Settings"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              _frenchLanguage ? "Apparence" : "Appearance",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
          ),
          SwitchListTile(
            secondary: Icon(
              _darkTheme ? Icons.dark_mode : Icons.light_mode,
              color: Colors.green,
            ),
            title: Text(_frenchLanguage ? "Thème sombre" : "Dark Theme"),
            subtitle: Text(
              _darkTheme
                  ? (_frenchLanguage ? "Activé" : "Enabled")
                  : (_frenchLanguage ? "Désactivé" : "Disabled"),
            ),
            value: _darkTheme,
            activeColor: Colors.green,
            onChanged: _handleThemeToggle,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              _frenchLanguage ? "Autres" : "Other",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.green),
            title: Text(_frenchLanguage ? "Notifications" : "Notifications"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}