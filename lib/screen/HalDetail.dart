import 'package:flutter/material.dart';

class HalDetail extends StatelessWidget {
  var menu;
  var harga;
  var gambar;
  var deskripsi;

  HalDetail({
    super.key,
    required this.menu,
    required this.harga,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(menu)),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(20)),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                gambar,
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 30),
            Text(
              menu,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),
            Text(
              'Rp.$harga',
              style: TextStyle(fontSize: 20, color: Colors.grey[800]),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                deskripsi,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
