import 'package:flutter/material.dart';

class KubusPage extends StatefulWidget {
  @override
  _KubusPageState createState() => _KubusPageState();
}

class _KubusPageState extends State<KubusPage> {
  TextEditingController sisi = TextEditingController();
  double hasil = 0;

  void hitungVolume() {
    double s = double.parse(sisi.text);
    setState(() {
      hasil = s * s * s;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Volume Kubus")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: sisi,
              decoration: InputDecoration(labelText: "Masukkan Sisi"),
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