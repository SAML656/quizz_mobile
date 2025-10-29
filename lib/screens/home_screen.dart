import 'package:flutter/material.dart';
import 'package:my_app/constants.dart';
import 'package:my_app/screens/quizsoal_screen.dart';
import 'package:my_app/screens/profile_screen.dart';
import 'package:my_app/screens/leaderboard_screen.dart';

// 2. Ubah menjadi StatefulWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 3. State untuk melacak halaman mana yang sedang aktif (0=Home, 1=Leaderboard, 2=Profile)
  int _selectedIndex = 0;

  // 4. Buat daftar semua halaman/widget yang akan ditampilkan
  static const List<Widget> _pages = <Widget>[
    HomePageContent(), // Konten Halaman Home (yang lama) ada di sini
    LeaderboardScreen(),
    ProfileScreen(),
  ];

  // 5. Fungsi yang akan dijalankan saat salah satu ikon di-tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Update state dengan indeks ikon yang baru di-tap
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 6. Body akan menampilkan halaman dari daftar _pages sesuai _selectedIndex
      body: _pages.elementAt(_selectedIndex),
      
      // 7. Hubungkan logika ke BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1c2d57),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withOpacity(0.5),
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex, // <-- Memberitahu item mana yang aktif
        onTap: _onItemTapped, // <-- Menjalankan fungsi saat item di-tap
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// 8. KONTEN HOME YANG LAMA KITA PINDAHKAN KE WIDGET TERPISAH
// Ini adalah praktik terbaik agar kode tetap rapi.
class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: backgroundGradient,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 0),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildMenuItem(
                      context: context,
                      iconPath: 'assets/images/buku.png',
                      title: 'Materi',
                      color: const Color(0xFFa491d9),
                      onTap: () {},
                    ),
                    const SizedBox(height: 30),
                    _buildMenuItem(
                      context: context,
                      iconPath: 'assets/images/hpkuis.png',
                      title: 'Soal',
                      color: const Color(0xFFee91a3),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const QuizSoalScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    _buildMenuItem(
                      context: context,
                      iconPath: 'assets/images/noteriwayat.png',
                      title: 'Riwayat',
                      color: const Color(0xFFf5b881),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32.0, 26.0, 20.0, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hai User!', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.yellow, size: 18),
                  SizedBox(width: 4),
                  Text('Affan', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ],
          ),
          Image.asset('assets/images/logoquizmate.png', height: 65),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
  required BuildContext context,
  required String iconPath,
  required String title,
  required Color color,
  required VoidCallback onTap,
  }) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      // 1. Beri tinggi yang tetap pada box utama
      height: 120, // Anda bisa sesuaikan tinggi box di sini
      padding: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // 2. Buat "slot" khusus untuk gambar dengan ukuran tetap
          SizedBox(
            width: 80,  // Lebar area gambar
            height: 80, // Tinggi area gambar
            child: Image.asset(
              iconPath,
              // 'height' dihapus dari sini agar gambar mengikuti ukuran SizedBox
            ),
          ),
          const SizedBox(width: 30), // Jarak antara gambar dan teks
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30, // Ukuran font juga disesuaikan agar proporsional
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
}