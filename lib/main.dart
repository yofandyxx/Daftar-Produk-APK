import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ROOT APP
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Tani Makmur',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomePage(),
    ); // MaterialApp
  }
}

// HOME PAGE
class HomePage extends StatefulWidget {
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  // Data produk[cite: 2]
  final List<Map<String, dynamic>> produk = [
    {"nama": "Jagung", "harga": 5000, "icon": "🌽"},
    {"nama": "Padi", "harga": 10000, "icon": "🌾"},
    {"nama": "Wortel", "harga": 7000, "icon": "🥕"},
  ];

  // Keranjang[cite: 2]
  List<Map<String, dynamic>> keranjang = [];

  // Fungsi tambah ke keranjang[cite: 2]
  void tambahKeKeranjang(Map<String, dynamic> item) {
    setState(() {
      keranjang.add(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${item['nama']} ditambahkan")),
    ); // SnackBar[cite: 2]
  }

  // Hitung total harga[cite: 2]
  int hitungTotal() {
    int total = 0;
    for (var item in keranjang) {
      total += item['harga'] as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Toko Tani Makmur"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CartPage(keranjang: keranjang, total: hitungTotal()),
                ),
              ); // Navigator[cite: 2]
            },
          ),
        ],
      ), // AppBar
      body: ListView.builder(
        itemCount: produk.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Text(
                produk[index]['icon'],
                style: TextStyle(fontSize: 28),
              ),
              title: Text(
                produk[index]['nama'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Rp${produk[index]['harga']}"),
              trailing: ElevatedButton(
                child: Text("Tambah"),
                onPressed: () {
                  tambahKeKeranjang(produk[index]);
                },
              ), // ElevatedButton[cite: 2]
            ), // ListTile
          ); // Card
        },
      ), // ListView.builder
    ); // Scaffold
  }
}

// CART PAGE[cite: 2]
class CartPage extends StatelessWidget {
  final List<Map<String, dynamic>> keranjang;
  final int total;

  CartPage({required this.keranjang, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: keranjang.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(keranjang[index]['nama']),
                  trailing: Text("Rp${keranjang[index]['harga']}"),
                ); // ListTile
              },
            ), // ListView.builder
          ), // Expanded
          Divider(),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Total: Rp $total",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ), // Text
          ), // Padding
        ],
      ), // Column
    ); // Scaffold
  }
}
