import 'package:flutter/material.dart';
import 'views/home_page.dart';

void main() => runApp(EziApp());

class EziApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Sans-Serif', // Pastikan font tersedia atau gunakan default
      ),
      home: HomePage(),
    );
  }
}