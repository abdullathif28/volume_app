import 'package:flutter/material.dart';
import 'kubus.dart';
import 'tabung.dart';
import 'bola.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Volume Bangun Ruang',
      home: MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hitung Volume Bangun Ruang"),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text("Kubus"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => KubusPage()),
              );
            },
          ),
          ListTile(
            title: Text("Tabung"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TabungPage()),
              );
            },
          ),
          ListTile(
            title: Text("Bola"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BolaPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}