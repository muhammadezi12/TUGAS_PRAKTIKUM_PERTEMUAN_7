import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  final UserController ctrl;
  ProfilePage({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil Saya"), centerTitle: true, elevation: 0),
      body: Column(
        children: [
          SizedBox(height: 20),
          Center(
            child: CircleAvatar(radius: 60, backgroundImage: NetworkImage(ctrl.avatarUrl)),
          ),
          SizedBox(height: 15),
          Text(ctrl.fullName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(ctrl.major, style: TextStyle(color: Colors.grey)),
          SizedBox(height: 30),
          
          ListTile(
            leading: Icon(Icons.badge_outlined),
            title: Text("NIM"),
            subtitle: Text(ctrl.nim),
          ),
          ListTile(
            leading: Icon(Icons.calendar_today_outlined),
            title: Text("Status"),
            subtitle: Text(ctrl.semester),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage())),
              child: Text("Pengaturan Aplikasi"),
            ),
          )
        ],
      ),
    );
  }
}