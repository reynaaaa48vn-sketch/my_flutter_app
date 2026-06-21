import &#39;package:flutter/material.dart&#39;;
import &#39;add_activity.dart&#39;;
 // Pastikan mengimpor halaman input Anda
class KategoriScreen extends StatelessWidget {
KategoriScreen({super.key});
// 1. Data Kategori dalam bentuk List Map
final List&lt;Map&lt;String, dynamic&gt;&gt; listKategori = [
{&quot;nama&quot;: &quot;Makanan&quot;, &quot;icon&quot;: Icons.restaurant, &quot;warna&quot;:
Colors.orange},
{&quot;nama&quot;: &quot;Transportasi&quot;, &quot;icon&quot;: Icons.directions_car, &quot;warna&quot;:
Colors.blue},
{&quot;nama&quot;: &quot;Belanja&quot;, &quot;icon&quot;: Icons.shopping_bag, &quot;warna&quot;:
Colors.green},
{&quot;nama&quot;: &quot;Hiburan&quot;, &quot;icon&quot;: Icons.sports_esports, &quot;warna&quot;:
Colors.purple},
{&quot;nama&quot;: &quot;Tagihan&quot;, &quot;icon&quot;: Icons.receipt_long, &quot;warna&quot;: Colors.red},
{&quot;nama&quot;: &quot;Pemasukan&quot;, &quot;icon&quot;: Icons.savings, &quot;warna&quot;: Colors.teal},
];
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(&quot;Pilih Kategori Transaksi&quot;),
backgroundColor: Colors.indigo,

),
body: Padding(
padding: const EdgeInsets.all(12.0),
// 2. Implementasi GridView.builder
child: GridView.builder(
itemCount: listKategori.length,
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2, // Mengatur agar menjadi 2 kolom
menyamping
crossAxisSpacing: 12, // Jarak horizontal antar kotak
mainAxisSpacing: 12, // Jarak vertikal antar kotak
childAspectRatio: 1.1, // Mengatur rasio tinggi &amp; lebar kotak
),
itemBuilder: (context, index) {
final item = listKategori[index];
return InkWell(
onTap: () {
// 3. Aksi saat kategori diklik: Pindah ke halaman input

Navigator.push(
context,
MaterialPageRoute(
builder: (context) =&gt;
AddActivityScreen(kategoriPilihan: item[&quot;nama&quot;]),
),
).then((dataBaru) {
// Jika dari halaman input mengirim data transaksi
baru, langsung lempar balik ke Home
if (dataBaru != null) {
Navigator.pop(context, dataBaru);
}
});
},
child: Card(
color: item[&quot;warna&quot;].withOpacity(0.15), // Warna latar
kotak tipis
elevation: 2,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(15),
side: BorderSide(color: item[&quot;warna&quot;], width: 1.5),
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
CircleAvatar(
radius: 28,
backgroundColor: item[&quot;warna&quot;],
child: Icon(item[&quot;icon&quot;], color: Colors.white,
size: 28),
),
const SizedBox(height: 12),
Text(
item[&quot;nama&quot;],
style: const TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
],
),
),

);
},
),
),
);
 }
}


class AddActivityScreen extends StatefulWidget {
// Tambahkan variabel penerima di constructor
final String kategoriPilihan;
const AddActivityScreen({super.key, required this.kategoriPilihan});
@override
State&lt;AddActivityScreen&gt; createState() =&gt; _AddActivityScreenState();
}

class _AddActivityScreenState extends State&lt;AddActivityScreen&gt; {
final TextEditingController _controllerKegiatan =
TextEditingController();
final TextEditingController _controllerNominal =
TextEditingController();
@override
void dispose() {
_controllerKegiatan.dispose();
_controllerNominal.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text(&quot;Tambah Transaksi&quot;)),
body: Padding(
padding: const EdgeInsets.all(20.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
// Tampilkan kategori yang dipilih dari halaman GridView

Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: Colors.grey[200],
borderRadius: BorderRadius.circular(8),
),
child: Text(
&quot;Kategori Dipilih: ${widget.kategoriPilihan}&quot;,
style: const TextStyle(fontWeight: FontWeight.bold,
fontSize: 16),
),

),
const SizedBox(height: 20),
TextField(
controller: _controllerKegiatan,
decoration: const InputDecoration(
labelText: &quot;Keterangan / Nama Kegiatan&quot;,
border: OutlineInputBorder(),
),
),
const SizedBox(height: 15),
TextField(
controller: _controllerNominal,
keyboardType: TextInputType.number,
decoration: const InputDecoration(
labelText: &quot;Nominal Uang (Rp)&quot;,
border: OutlineInputBorder(),
),
),
const SizedBox(height: 25),
SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed: () {
if (_controllerKegiatan.text.isNotEmpty &amp;&amp;
_controllerNominal.text.isNotEmpty) {
// Kirim data Map lengkap beserta kategorinya balik
ke Home
Map&lt;String, dynamic&gt; dataBaru = {
&quot;kegiatan&quot;: _controllerKegiatan.text,
&quot;nominal&quot;: int.parse(_controllerNominal.text),
&quot;kategori&quot;: widget.kategoriPilihan, // Data
kategori ikut disimpan
};
Navigator.pop(context, dataBaru);
}
},
child: const Text(&quot;Simpan Transaksi&quot;),
),
),
],
),
),
);
}
}