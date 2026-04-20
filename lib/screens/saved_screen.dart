import 'package:flutter/material.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Yêu thích',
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
            Icon(Icons.bookmark_border, size: 80, color: const Color(0xFFD4C3BA).withOpacity(0.5)),
            const SizedBox(height: 24),
            const Text(
              'Chưa có địa điểm nào',
              style: TextStyle(
                color: Color(0xFF553722),
                fontSize: 24,
                fontFamily: 'Noto Serif',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Các quán cafe bạn lưu sẽ xuất hiện ở đây.',
              style: TextStyle(
                color: Color(0xFF6D5B4F),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
