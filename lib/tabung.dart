import 'package:flutter/material.dart';
import 'dart:math';

class TabungPage extends StatefulWidget {
  @override
  _TabungPageState createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  TextEditingController jari = TextEditingController();
  TextEditingController tinggi = TextEditingController();
  double hasil = 0;

  void hitungVolume() {
    double r = double.parse(jari.text);
    double t = double.parse(tinggi.text);

    setState(() {
      hasil = pi * r * r * t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Volume Tabung")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: jari,
              decoration: InputDecoration(labelText: "Jari-jari"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: tinggi,
              decoration: InputDecoration(labelText: "Tinggi"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: hitungVolume,
              child: Text("Hitung"),
            ),
            SizedBox(height: 20),
            Text("Volume = $hasil"),
          ],
        ),
      ),
    );
  }
}