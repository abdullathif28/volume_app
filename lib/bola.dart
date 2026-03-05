import 'package:flutter/material.dart';
import 'dart:math';

class BolaPage extends StatefulWidget {
  @override
  _BolaPageState createState() => _BolaPageState();
}

class _BolaPageState extends State<BolaPage> {
  TextEditingController jari = TextEditingController();
  double hasil = 0;

  void hitungVolume() {
    double r = double.parse(jari.text);

    setState(() {
      hasil = 4 / 3 * pi * r * r * r;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Volume Bola")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: jari,
              decoration: InputDecoration(labelText: "Jari-jari"),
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