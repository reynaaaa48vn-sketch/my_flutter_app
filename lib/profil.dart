import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Pengguna"),
        backgroundColor: const Color.fromARGB(255, 8, 16, 62),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // GANTI ICON LAMA DENGAN INI
            CircleAvatar(
              radius: 74,
              backgroundColor: const Color.fromARGB(255, 107, 123, 212),
              child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage(
                  'assets/profil1.jpg',
                ), // Pastikan gambar ini ada di folder assets
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Park Ji-Sung",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text("Siswa SMK RPL"),
            const SizedBox(height: 30),
            // Tombol kembali yang kita buat di pertemuan sebelumnya
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Kembali ke Dashboard"),
            ),
          ],
        ),
      ),
    );
  }
}