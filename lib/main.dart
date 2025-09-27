import 'package:flutter/material.dart';
import 'profil.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Penyewaan Motor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Menghilangkan banner debug
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ini adalah widget dasar utama untuk struktur halaman
      return Scaffold(
      // 1. AppBar (Bagian Atas)
      appBar: AppBar(
        title: const Text('Penyewaan Motor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      // 2. Body (Isi Halaman)
      // Menggunakan ListView agar konten bisa di-scroll
      body: ListView(
        // Memberi sedikit jarak dari tepi layar
        padding: const EdgeInsets.all(16.0),
        children: [
          // Elemen 1: Kotak Pencarian
          _buildSearchBar(),
          // Memberi jarak vertikal antar elemen
          const SizedBox(height: 24.0),
          // Elemen 2: Label "Pilihan Populer"
          _buildSectionTitle('Pilihan Populer'),
          const SizedBox(height: 16.0),
          // Elemen 3: Daftar Motor
          _buildMotorItem('Vario 160', 'Rp 100.000 / hari', 'assets/vario160.png'),
          const SizedBox(height: 16.0),
          _buildMotorItem('Vario 150', 'Rp 80.000 / hari', 'assets/vario150.png'),
          const SizedBox(height: 16.0),
          _buildMotorItem('NMAX', 'Rp 100.000 / hari', 'assets/nmax.png'),
          const SizedBox(height: 16.0),
          _buildMotorItem('XMAX', 'Rp 200.000 / hari', 'assets/xmax.png'),
          const SizedBox(height: 16.0),
          _buildMotorItem('PCX', 'Rp 100.000 / hari', 'assets/pcx.png'),
          const SizedBox(height: 16.0),
          _buildMotorItem('ADV', 'Rp 150.000 / hari', 'assets/adv.png'),
          const SizedBox(height: 16.0),
        ],
      ),
    );
  }

  // Widget untuk membuat Kotak Pencarian
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(30.0),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8.0),
          Text(
            'Cari motor...',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Widget untuk membuat judul seksi seperti "Pilihan Populer"
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Widget untuk membuat satu item/kartu motor
  Widget _buildMotorItem(String name, String price, String imagePath) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Bagian Kiri: Gambar Motor
          // Menggunakan AssetImage untuk memuat gambar dari folder assets
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              imagePath,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              // Jika gambar gagal dimuat, tampilkan ikon sebagai pengganti
              errorBuilder: (context, error, stackTrace) {
                return Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[300],
                    child: const Icon(Icons.two_wheeler, color: Colors.grey));
              },
            ),
          ),
          const SizedBox(width: 16.0),
          // Bagian Kanan: Detail Motor (menggunakan Expanded agar responsif)
          Expanded(
            child: Column(
              // Menjadikan teks rata kiri
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8.0),
                // Tombol Sewa Sederhana
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: const Text(
                      'Sewa',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}