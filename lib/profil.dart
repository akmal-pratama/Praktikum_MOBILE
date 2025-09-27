import 'package:flutter/material.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar untuk halaman profil
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
        backgroundColor: Colors.white, 
      ),
      // Body untuk isi halaman profil
      body: ListView(
        children: <Widget>[
          // Bagian Header Profil
          Container(
            padding: const EdgeInsets.all(32.0),
            color: Colors.blue[50],
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Widget untuk menampilkan foto profil dalam bentuk lingkaran
                CircleAvatar(
                  radius: 50,
                  // Placeholder jika tidak ada gambar
                  backgroundColor: Colors.grey,
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 16.0),
                Text(
                  'Nama Pengguna',
                  style: TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.0),
                Text(
                  'email.pengguna@example.com',
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // Menu Pilihan
          // ListTile adalah widget yang bagus untuk membuat baris menu
          const ListTile(
            leading: Icon(Icons.edit),
            title: Text('Edit Profil'),
            trailing: Icon(Icons.chevron_right),
            // onTap: () {}, // Aksi untuk edit profil
          ),
          const Divider(), // Garis pemisah
          const ListTile(
            leading: Icon(Icons.history),
            title: Text('Riwayat Sewa'),
            trailing: Icon(Icons.chevron_right),
            // onTap: () {}, // Aksi untuk riwayat sewa
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text(
              'Keluar',
              style: TextStyle(color: Colors.red),
            ),
            // onTap: () {}, // Aksi untuk keluar
          ),
        ],
      ),
    );
  }
}