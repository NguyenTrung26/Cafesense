import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Cá nhân',
          style: TextStyle(
            color: Color(0xFF553722),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF553722), width: 2),
              ),
              child: const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80'),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Hồ sơ của bạn',
              style: TextStyle(
                color: Color(0xFF553722),
                fontSize: 24,
                fontFamily: 'Noto Serif',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFEAE8E5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Gia nhập từ T4/2026', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 12)),
            )
          ],
        ),
      ),
    );
  }
}
