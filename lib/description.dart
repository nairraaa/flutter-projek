import 'package:flutter/material.dart';

class ProductApp extends StatelessWidget {
  @override
  Widget build(BuildContext c) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final Color babyPurple = Color(0xFFE6E6FA);

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      backgroundColor: babyPurple,
      appBar: AppBar(
        backgroundColor: babyPurple,
        elevation: 0,
        title: Text('Omah Ungu', style: TextStyle(color: Colors.black87)),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                c,
                MaterialPageRoute(builder: (_) => ProductDetailPage()),
              );
            },
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    color: Colors.purple[100],
                    child: Icon(Icons.image, size: 40, color: Colors.white),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      "Ungu Imut",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Color babyPurple = Color(0xFFE6E6FA);

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      backgroundColor: babyPurple,
      appBar: AppBar(
        backgroundColor: babyPurple,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(c),
        ),
        title: Text('Detail Ungu', style: TextStyle(color: Colors.black87)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(30),
            child: Container(
              width: double.infinity,
              height: 200,
              color: Colors.purple[100],
              child: Icon(Icons.image, size: 80, color: Colors.white),
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Ungu Imut",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("Rp 199.000",
                      style: TextStyle(fontSize: 18, color: Colors.deepPurple)),
                  SizedBox(height: 20),
                  Text(
                    "Ini ungu bangeeet, enak dipake, imut banget! Cocok buat main sama temen.",
                    style: TextStyle(fontSize: 16),
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Belum ada aksi, tapi bisa buat tambah ke keranjang
                      },
                      child: Text("Tambah Keranjang",
                          style: TextStyle(fontSize: 16)),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
