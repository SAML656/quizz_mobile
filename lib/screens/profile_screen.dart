import 'package:flutter/material.dart';
import 'package:my_app/constants.dart'; // Import gradasi background
import 'package:my_app/screens/login_screen.dart'; // <-- 1. PENTING: Import halaman LoginScreen

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // 2. Buat fungsi terpisah untuk menampilkan dialog agar kode lebih rapi
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        // 3. Gunakan AlertDialog untuk membuat pop-up
        return AlertDialog(
          title: const Text('Konfirmasi Logout'),
          content: const Text('Apakah Anda yakin untuk logout?'),
          actions: [
            // 4. Tombol "Tidak"
            TextButton(
              onPressed: () {
                // Tutup dialog saat ditekan
                Navigator.of(ctx).pop();
              },
              child: const Text('Tidak'),
            ),
            // 5. Tombol "Ya"
            TextButton(
              onPressed: () {
                // 6. Navigasi ke LoginScreen dan hapus semua halaman sebelumnya
                // Ini penting agar pengguna tidak bisa kembali (back) ke halaman home setelah logout
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
              child: const Text('Ya'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: backgroundGradient,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Logo Aplikasi
              Image.asset(
                'assets/images/logoquizmate.png', // Sesuaikan path logo Anda
                height: 155,
              ),
              const SizedBox(height: 35),

              // 2. Info Card untuk Nickname
              _buildInfoCard(title: 'Nickname', value: 'User 1'),
              const SizedBox(height: 20),

              // 3. Info Card untuk Jumlah Quiz
              _buildInfoCard(title: 'Jumlah Quiz', value: '15'),
              const SizedBox(height: 40),

              // 4. Tombol OK
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Warna hijau
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'OK',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // 5. Tombol Logout
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    // 7. Panggil fungsi dialog yang sudah kita buat
                    _showLogoutDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Warna merah
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget agar tidak duplikasi kode untuk info card
  Widget _buildInfoCard({required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 40.0, bottom: 8.0),
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
        Container(
          width: 300,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: BoxDecoration(
            color: const Color(0xFFa491d9),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}