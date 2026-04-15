import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pengaturan")),
      body: ListView(
        children: [
          SwitchListTile(value: true, onChanged: (v) {}, title: Text("Notifikasi")),
          ListTile(leading: Icon(Icons.dark_mode), title: Text("Mode Gelap"), trailing: Icon(Icons.chevron_right)),
          ListTile(leading: Icon(Icons.language), title: Text("Bahasa"), trailing: Icon(Icons.chevron_right)),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Keluar", style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
          ),
        ],
      ),
    );
  }
}