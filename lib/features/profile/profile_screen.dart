import 'package:flutter/material.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/bottom_nav_widget.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/top_app_bar_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBarWidget(
        title: 'Profile',
      ),
      bottomNavigationBar: const BottomNavWidget(currentIndex: 2),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),
          Center(
            child: ClipOval(
              child: Image.asset(
                'assets/images/profile.png',
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 110,
                    height: 110,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.person, size: 50),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Celine Manik',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'IFS23048',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informasi Aplikasi',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  const Text('Nama Aplikasi: Wisata Review'),
                  const SizedBox(height: 8),
                  const Text('Topik: Review Tempat Wisata'),
                  const SizedBox(height: 8),
                  const Text(
                    'Deskripsi: Aplikasi ini menampilkan daftar tempat wisata lengkap dengan gambar, lokasi, rating, deskripsi, dan review singkat.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tentang Saya',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  const Text('Celine Manik'),
                  const SizedBox(height: 8),
                  const Text('NIM: IFS23048'),
                  const SizedBox(height: 8),
                  const Text('Informatika 2023'),
                  const SizedBox(height: 8),
                  const Text('Mata Kuliah: Pengembangan Aplikasi Mobile'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}