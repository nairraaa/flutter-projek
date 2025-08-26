import 'package:flutter/material.dart';
import 'description.dart';
import 'home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => PizzaHomePage(),
        '/profile': (context) => ProfilePage(),
        '/description': (context) => ProductDetailPage(),
      },
    );
  }
}

class ProfilePage extends StatelessWidget {
  final Color pastelPurple = Color(0xFFE6E6FA);
  final Color darkText = Colors.black87;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pastelPurple,
      appBar: AppBar(
        backgroundColor: pastelPurple,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: darkText),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Profile', style: TextStyle(color: darkText)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 30),
            color: pastelPurple,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.purple[100],
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                SizedBox(height: 10),
                Text(
                  'Nera User',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  'nerot@example.com',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: ListView(
                padding: EdgeInsets.all(10),
                children: [
                  _buildMenuItem(Icons.person, "Akun", "Ubah info pribadi"),
                  _buildMenuItem(Icons.settings, "Pengaturan",
                      "Privasi, bahasa, dan lainnya"),
                  _buildMenuItem(Icons.notifications, "Notifikasi",
                      "Atur notifikasi aplikasi"),
                  _buildMenuItem(
                      Icons.help_outline, "Bantuan", "FAQ atau hubungi kami"),
                  ListTile(
                    leading: Icon(Icons.shopping_bag, color: Colors.deepPurple),
                    title: Text(
                      'Deskripsi Produk',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Klik untuk lihat detail'),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.pushNamed(context, '/description');
                    },
                  ),
                  Divider(height: 30),
                  _buildMenuItem(
                    Icons.logout,
                    "Keluar",
                    "Logout dari akun ini",
                    isLogout: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle,
      {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.purple[100] : Colors.purple),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Tambahkan fungsi jika diperlukan
      },
    );
  }
}
