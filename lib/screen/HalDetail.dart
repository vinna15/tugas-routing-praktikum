import 'package:flutter/material.dart';

class HalDetail extends StatelessWidget {
  var menu;
  var harga;
  var gambar;

  HalDetail({
    super.key, required this.menu, required this.harga, required this.gambar
      }
    );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              gambar,
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 30,),
            Text(menu),
            Text(harga)
          ],
        ),
      ),
    );
  }
}