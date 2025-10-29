import 'package:flutter/material.dart';
import './home_screen.dart'; // Halaman untuk Pelajar
import './homepengajar_screen.dart'; // Halaman untuk Pengajar
import '../constants.dart';
import './register_screen.dart';
import './forgot_password_screen.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

enum UserRole { pengajar, pelajar }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  UserRole _selectedRole = UserRole.pelajar;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // REVISI FUNGSI LOGIN DI SINI
  void _login() async {
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username dan password tidak boleh kosong'),
        ),
      );
      return;
    }

    // Tampilkan indikator loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final response = await http.post(
        Uri.parse('http://10.194.146.242:4000/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': username, 'password': password}),
      );

      Navigator.of(context).pop(); // Tutup dialog loading

      print('Login response status 2: ${response.statusCode}');
      print('Login response body 2: ${response.body}');
      

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Misal response API mengandung token dan role
        final token = data['token'];
        final role = data['role'];

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Login berhasil sebagai $role')));

        // Arahkan ke halaman sesuai role (bisa juga pakai _selectedRole)
        if (role == 'Pengajar' || _selectedRole == UserRole.pengajar) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomePengajarScreen()),
          );
        } else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
      } else {
        // Kalau gagal login
        final error = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Login gagal: ${error['message'] ?? 'Periksa kembali username/password'}',
            ),
          ),
        );
      }
    } catch (e) {
      Navigator.of(context).pop(); // Tutup loading
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Terjadi kesalahan: $e')));
    }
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
                  Image.asset('assets/images/logoquizmate.png', height: 130),
                  const SizedBox(height: 40),
                  Text(
                    _selectedRole == UserRole.pengajar
                        ? 'Selamat Datang, Pengajar!'
                        : 'Hai, Pelajar! Siap untuk belajar hal baru?',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildTextField(
                    controller: _usernameController,
                    hintText: 'Username',
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    controller: _passwordController,
                    hintText: 'Password',
                    isPassword: true,
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForgotPasswordScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          216,
                          210,
                          210,
                        ),
                        foregroundColor: const Color(0xFF2A2A72),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildRoleSelector(),
                  const SizedBox(height: 20),
                  _buildRegisterLink(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ... sisa kode dan helper widget tidak ada perubahan
  Widget _buildRoleSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => setState(() => _selectedRole = UserRole.pengajar),
          child: Text(
            'Pengajar',
            style: TextStyle(
              color: _selectedRole == UserRole.pengajar
                  ? Colors.white
                  : Colors.white54,
              fontSize: 16,
              fontWeight: _selectedRole == UserRole.pengajar
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text('|', style: TextStyle(color: Colors.white54, fontSize: 16)),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => setState(() => _selectedRole = UserRole.pelajar),
          child: Text(
            'Pelajar',
            style: TextStyle(
              color: _selectedRole == UserRole.pelajar
                  ? Colors.white
                  : Colors.white54,
              fontSize: 16,
              fontWeight: _selectedRole == UserRole.pelajar
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 24,
        ),
      ),
    );
  }

  Widget _buildRegisterLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Belum punya akun?',
          style: TextStyle(color: Colors.white70),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RegisterScreen()),
            );
          },
          child: const Text(
            'Buat akun',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
