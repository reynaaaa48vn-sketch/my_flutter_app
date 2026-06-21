import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profil Pertamaku'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Widget Ikon (Bisa dianggap sebagai foto profil)
              CircleAvatar(
                radius: 74,
                backgroundColor: Colors.indigo,
                child: CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage(
                    'profil.jpg',
                  ), // Pastikan gambar ini ada di folder assets
                ),
              ),

              // Widget Teks Nama
              const Text(
                'Park Ji-Sung',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              // Widget Teks Deskripsi
              const Text('Siswa SMK RPL - Belajar Flutter'),
              const SizedBox(height: 20), // Memberi jarak kosong
              // Widget Row untuk info tambahan
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.location_on, color: Colors.red),
                  Text('Jakarta, Indonesia'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}