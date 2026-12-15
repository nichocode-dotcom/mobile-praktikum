import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/kedua.dart';
import 'package:flutter_application_2/grid_page.dart';
import 'package:flutter_application_2/main.dart';
import 'package:flutter_application_2/add_user.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.userName});

  final String? userName;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 213, 213),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: const BoxDecoration(
                color: Color(0xFF0877B9),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage(
                          'https://i.pinimg.com/474x/21/9b/94/219b9453e2cd5d42855de249c7f23be2.jpg',
                        ),
                      ),
                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.userName == null || widget.userName!.isEmpty
                                  ? 'Halo!'
                                  : 'Halo, ${widget.userName}!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Selamat datang kembali', // <-- Teks persis di bawah "Hello, Nicho!"
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        tooltip: 'Informasi Aplikasi',
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                icon: const Icon(
                                  Icons.notifications_active_rounded,
                                  color: Colors.blue,
                                  size: 48,
                                ),
                                title: const Text('Informasi Terbaru', textAlign: TextAlign.center),
                                content: const Text(
                                  'Selamat datang! '
                                  'Periksa informasi dan notifikasi '
                                  'terbaru Anda di sini.',
                                  textAlign: TextAlign.center,
                                ),
                                actionsAlignment: MainAxisAlignment.center,
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Mengerti'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: const Icon(Icons.notifications_none, color: Colors.white),
                      ),
                      IconButton(
                        tooltip: 'Buka halaman kelas',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const KelasPemrogramanI(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.school_outlined,
                          color: Colors.white,
                        )
                      ),
                      IconButton(
                        tooltip: 'Buka halaman GridView',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GridPage(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.grid_view_rounded,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Logout',
                        onPressed: () {
                          showDialog<void>(
                            context: context,
                            builder: (dialogContext) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                icon: const Icon(
                                  Icons.logout_rounded,
                                  color: Colors.redAccent,
                                  size: 48,
                                ),
                                title: const Text(
                                  'Konfirmasi Logout',
                                  textAlign: TextAlign.center,
                                ),
                                content: const Text(
                                  'Apakah Anda yakin ingin keluar dari aplikasi?',
                                  textAlign: TextAlign.center,
                                ),
                                actionsAlignment: MainAxisAlignment.center,
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                    },
                                    child: const Text('Batal'),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.redAccent,
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Berhasil logout.'),
                                          behavior: SnackBarBehavior.floating,
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MyHomePage(
                                            title: 'Halaman Login Flutter',
                                          ),
                                        ),
                                        (route) => false,
                                      );
                                    },
                                    child: const Text('Logout'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: const Icon(
                          Icons.logout_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const CompanyInfoCarousel(),
                    SizedBox(height: 15),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rencana Hari Ini",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 12),

                          Text(
                            'Pilih pekerjaan yang paling ingin kamu selesaikan, lalu sisakan waktu untuk beristirahat di sela kegiatan.',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ide Baru",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 12),

                          Text(
                            'Simpan gagasan yang muncul, meski masih sederhana. Kamu bisa mengembangkannya saat sudah siap.',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ruang untuk Fokus',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Rapikan hal yang mengganggu perhatian dan kerjakan satu hal dalam satu waktu.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SimpanUserPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.person_add_alt_1),
                        label: const Text('Simpan user'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0877B9),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: selectedIndex,
                onTap: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },

                selectedItemColor: const Color(0xFF0877B9),
                unselectedItemColor: Colors.grey,
                backgroundColor: Colors.white,
                elevation: 0,
                selectedFontSize: 11,
                unselectedFontSize: 11,

                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Beranda'),
                  BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Food'),
                  BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'QRIS'),
                  BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Sukha'),
                  BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Loyalty'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CompanyInfoCarousel extends StatefulWidget {
  const CompanyInfoCarousel({super.key});

  @override
  State<CompanyInfoCarousel> createState() => _CompanyInfoCarouselState();
}

class _CompanyInfoCarouselState extends State<CompanyInfoCarousel> {
  static const _slides = [
    (
      title: 'Profil perusahaan',
      body: 'Tambahkan ringkasan profil dan latar belakang perusahaan di sini.',
    ),
    (
      title: 'Informasi terbaru',
      body: 'Bagikan pengumuman atau kabar terbaru perusahaan pada bagian ini.',
    ),
    (
      title: 'Produk dan layanan',
      body: 'Jelaskan produk atau layanan perusahaan di sini.',
    ),
  ];

  final PageController _pageController = PageController();
  Timer? _timer;
  int _activeIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (!MediaQuery.of(context).disableAnimations) {
      _timer = Timer.periodic(const Duration(seconds: 4), (_) {
        if (!_pageController.hasClients) return;
        final nextPage = (_activeIndex + 1) % _slides.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOut,
        );
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const biruUtama = Color(0xFF0877B9);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informasi perusahaan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 112,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) => setState(() => _activeIndex = index),
              itemBuilder: (context, index) {
                final slide = _slides[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      slide.title,
                      style: const TextStyle(
                        color: biruUtama,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(slide.body),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _slides.length,
              (index) => Container(
                width: index == _activeIndex ? 18 : 7,
                height: 7,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: index == _activeIndex ? biruUtama : Colors.black26,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
