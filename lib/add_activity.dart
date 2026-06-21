import 'package:flutter/material.dart';

class AddActivity extends StatefulWidget {
  const AddActivity({super.key});

  @override
  State<AddActivity> createState() => _AddActivityState();
}

class _AddActivityState extends State<AddActivity> {
  final TextEditingController _controllerKegiatan = TextEditingController();
  final TextEditingController _controllerNominal = TextEditingController();

  @override
  void dispose() {
    _controllerKegiatan.dispose();
    _controllerNominal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Kegiatan'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // --- INPUT NAMA KEGIATAN (DENGAN IKON PENSIL) ---
            TextField(
              controller: _controllerKegiatan,
              decoration: const InputDecoration(
                labelText: 'Nama Kegiatan',
                hintText: "Contoh: Beli Buku",
                // --- KREATIVITAS 1: IKON PENSIL ---
                prefixIcon: Icon(Icons.edit, color: Colors.indigo),
                // ----------------------------------
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.indigo, width: 2.0),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- INPUT NOMINAL (DENGAN IKON DOLAR) ---
            TextField(
              controller: _controllerNominal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nominal Uang',
                hintText: "Contoh: 50000",
                // --- KREATIVITAS 2: IKON DOLAR ---
                prefixIcon: Icon(Icons.attach_money, color: Colors.indigo),
                // ----------------------------------
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.indigo, width: 2.0),
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (_controllerKegiatan.text.isEmpty ||
                    _controllerNominal.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Isi semua datanya dulu Boss!'),
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              },
              child: const Text(
                'Simpan Kegiatan',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}