import 'package:flutter/material.dart';
import 'package:my_app/constants.dart';
import 'package:my_app/screens/leaderboard_screen.dart';
import 'package:my_app/screens/profilepengajar_screen.dart';

class HomePengajarScreen extends StatefulWidget {
  const HomePengajarScreen({super.key});

  @override
  State<HomePengajarScreen> createState() => _HomePengajarScreenState();
}

class _HomePengajarScreenState extends State<HomePengajarScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePengajarPageContent(),
    LeaderboardScreen(),
    ProfilePengajarScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
      // FOOTER DIBUNGKUS DENGAN ClipRRect
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF1c2d57),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(0.5),
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Leaderboard'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class HomePengajarPageContent extends StatelessWidget {
  const HomePengajarPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGuru,
      body: Column(
        children: [
          // HEADER MENGGUNAKAN DECORATION
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 40, 64, 126),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: _buildHeader(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildMenuItem(context: context, iconPath: 'assets/images/buku.png', title: 'Materi', color: const Color(0xFFa491d9), onTap: () {}),
                  const SizedBox(height: 30),
                  _buildMenuItem(context: context, iconPath: 'assets/images/hpkuis.png', title: 'Input Soal', color: const Color(0xFFee91a3), onTap: () {}),
                  const SizedBox(height: 30),
                  _buildMenuItem(context: context, iconPath: 'assets/images/noteriwayat.png', title: 'Kontrol Soal', color: const Color(0xFFf5b881), onTap: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32.0, 10.0, 20.0, 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hai Pengajar!', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('Pengajar 1', style: TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
          Image.asset('assets/images/logoquizmate.png', height: 65),
        ],
      ),
    );
  }

  Widget _buildMenuItem({required BuildContext context, required String title, required String iconPath, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        padding: const EdgeInsets.symmetric(horizontal: 30),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        child: Row(
          children: [
            SizedBox(width: 80, height: 80, child: Image.asset(iconPath)),
            const SizedBox(width: 30),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}