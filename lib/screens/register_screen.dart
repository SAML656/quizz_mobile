import 'package:flutter/material.dart';
import '../constants.dart';
import 'login_screen.dart';

// enum UserRole bisa dipindahkan ke file constants.dart agar bisa diakses global
enum UserRole { pengajar, pelajar }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _namaController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  
  UserRole _selectedRole = UserRole.pelajar;

  @override
  void dispose() {
    _namaController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 1. REVISI FUNGSI REGISTER
  void _register() {
    // Di sini Anda bisa menambahkan validasi, misalnya:
    // if (_namaController.text.isEmpty || _usernameController.text.isEmpty) {
    //   // tampilkan pesan error
    //   return;
    // }

    // Tampilkan dialog sukses
    showDialog(
      context: context,
      barrierDismissible: false, // Pengguna harus menekan tombol untuk menutup
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Pendaftaran Berahsil'),
          content: const Text('Akun Anda sudah terdaftar. Silakan login.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                // Tutup dialog
                Navigator.of(dialogContext).pop(); 
              },
            ),
          ],
        );
      },
    ).then((_) {
      // Kode di dalam .then() akan dijalankan SETELAH dialog ditutup
      // Kembali ke halaman login
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: backgroundGradient,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  const Text('Buat Akun Baru', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  Text('Daftar sebagai ${_selectedRole == UserRole.pengajar ? 'Pengajar' : 'Pelajar'}', style: const TextStyle(fontSize: 16, color: Colors.white70)),
                  const SizedBox(height: 30),
                  _buildRoleSelector(),
                  const SizedBox(height: 30),
                  _buildTextField(controller: _namaController, hintText: 'Nama Lengkap'),
                  const SizedBox(height: 20),
                  _buildTextField(controller: _usernameController, hintText: 'Username'),
                  const SizedBox(height: 20),
                  _buildTextField(controller: _passwordController, hintText: 'Password', isPassword: true),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _register, // <-- Panggil fungsi register yang sudah direvisi
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 216, 210, 210),
                        foregroundColor: const Color(0xFF2A2A72),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text('Daftar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildLoginLink(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ... (sisa helper widget tidak ada perubahan)
  Widget _buildRoleSelector() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      GestureDetector(onTap: () => setState(() => _selectedRole = UserRole.pengajar), child: Text('Pengajar', style: TextStyle(color: _selectedRole == UserRole.pengajar ? Colors.white : Colors.white54, fontSize: 16, fontWeight: _selectedRole == UserRole.pengajar ? FontWeight.bold : FontWeight.normal))),
      const SizedBox(width: 10),
      const Text('|', style: TextStyle(color: Colors.white54, fontSize: 16)),
      const SizedBox(width: 10),
      GestureDetector(onTap: () => setState(() => _selectedRole = UserRole.pelajar), child: Text('Pelajar', style: TextStyle(color: _selectedRole == UserRole.pelajar ? Colors.white : Colors.white54, fontSize: 16, fontWeight: _selectedRole == UserRole.pelajar ? FontWeight.bold : FontWeight.normal))),
    ]);
  }

  Widget _buildTextField({required TextEditingController controller, required String hintText, bool isPassword = false}) {
    return TextField(controller: controller, obscureText: isPassword, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: hintText, hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white.withOpacity(0.1), border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24)));
  }

  Widget _buildLoginLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Sudah punya akun?', style: TextStyle(color: Colors.white70)),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Login', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}