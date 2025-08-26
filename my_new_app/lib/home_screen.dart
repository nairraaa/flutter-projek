import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text("Produk 1"),
            subtitle: const Text("Klik untuk detail"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailScreen(
                    title: "Produk 1",
                    description: "Deskripsi Produk 1",
                  ),
                ),
              );
            },
          ),
          ListTile(
            title: const Text("Produk 2"),
            subtitle: const Text("Klik untuk detail"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailScreen(
                    title: "Produk 2",
                    description: "Deskripsi Produk 2",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
