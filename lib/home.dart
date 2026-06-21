import 'package:flutter/material.dart';
import 'profil.dart';
import 'add_activity.dart'; // Pastikan file ini ada dan sudah dibuat sesuai instruksis

// Jika ada file add_activity.dart, jangan lupa import di sini ya Boss
// import 'add_activity.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<String> daftarKegiatan = [
    "Beli makan siang",
    "Bayar token",
    "Bayar uang kas sekolah",
    "Beli tiket bioskop",
    "Bensin motor",
    "Beli es jeruk",
    "Beli susu kedelai",
    "Beli kouta internet",
    "Beli cilor",
    "Beli maklor",
    "Beli takoyaki",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Keuangan"),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // Di sini kita arahkan ke profil (ProfilScreen)
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: daftarKegiatan.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: index % 2 == 0 ? Colors.blue : Colors.green,
                child: const Icon(Icons.monetization_on, color: Colors.white),
              ),
              title: Text(daftarKegiatan[index]),
              subtitle: const Text("Hari ini"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilScreen()),
                );
              },
            ),
          );
        },
      ),

      // INI TOMBOL DARI GURU (Hanya satu saja di sini)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo, // Tambahin biar warnanya sama keren
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddActivity()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}