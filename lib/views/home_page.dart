import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  final UserController controller = UserController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Halo,", style: TextStyle(fontSize: 16, color: Colors.grey)),
              Text(controller.fullName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 25),
              
              // Banner Utama
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.blueAccent, Colors.indigo]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("NIM: ${controller.nim}", style: TextStyle(color: Colors.white70)),
                          Text("Mahasiswa Aktif", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Icon(Icons.school, color: Colors.white, size: 40),
                  ],
                ),
              ),
              SizedBox(height: 30),

              Text("Statistik Akademik", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 15),
              
              // Grid Statistik
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
                itemCount: controller.stats.length,
                itemBuilder: (context, index) {
                  var item = controller.stats[index];
                  return Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(IconData(item['icon'], fontFamily: 'MaterialIcons'), color: Colors.blue),
                        Text(item['value'], style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(item['label'], style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage(ctrl: controller)));
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}