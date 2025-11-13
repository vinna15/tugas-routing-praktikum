import 'package:flutter/material.dart';
import 'package:tugas_routing/model/makanan.dart';
import 'package:tugas_routing/screen/HalDetail.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    var menus = Makanan();
    return Scaffold(
      appBar: AppBar(
        title: Text("Menu Makanan")
        ),
      body: ListView.builder(
        itemCount: menus.menu.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: InkWell(
              hoverColor: const Color.fromARGB(255, 185, 183, 183),
              splashColor: const Color.fromARGB(255, 67, 120, 228),
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => HalDetail(
                      menu: menus.menu[index], 
                      harga: menus.harga[index],
                      gambar: menus.image[index],
                      deskripsi: menus.deskripsi[index],
                      ),
                    )
                  );
              },
              child: ListTile(
                leading: Icon(
                  Icons.food_bank_rounded,
                  color: Colors.lightGreen[900],
                ),
              title: Text(menus.menu[index]),
              subtitle: Text(menus.harga[index]),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: Colors.black,
              ),
            ),
            )

          );
      }
     ),
    );
  }
}