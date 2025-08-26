import 'package:flutter/material.dart';

void main() {
  runApp(PizzaApp());
}

class PizzaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cake Menu',
      debugShowCheckedModeBanner: false,
      home: PizzaHomePage(),
      routes: {
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}

class PizzaHomePage extends StatelessWidget {
  final List<Map<String, String>> pizzas = [
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=220',
    },
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=220',
    },
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=2208',
    },
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=220',
    },
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=220a',
    },
    {
      'name': 'Blueberry Cake',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.f0h_LH6QuLHP-yKD-lAYSQHaEo?pid=Api&P=0&h=220',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Pizza'),
        backgroundColor: Colors.purple[100],
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: pizzas.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 3 / 4,
          ),
          itemBuilder: (context, index) {
            final pizza = pizzas[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    blurRadius: 6,
                    offset: Offset(2, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(15)),
                      child: Image.network(
                        pizza['image']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    pizza['name']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.purple[100],
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Halaman profile sementara (bisa diganti dengan file profile.dart kamu)
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil"),
        backgroundColor: Colors.purple[100],
      ),
      body: Center(
        child: Text("Ini halaman profil"),
      ),
    );
  }
}
