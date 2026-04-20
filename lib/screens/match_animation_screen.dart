import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'match_rationale_screen.dart';

import 'home_page.dart';

class MatchAnimationScreen extends StatefulWidget {
  const MatchAnimationScreen({Key? key}) : super(key: key);

  @override
  State<MatchAnimationScreen> createState() => _MatchAnimationScreenState();
}

class _MatchAnimationScreenState extends State<MatchAnimationScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..addListener(() {
        setState(() {});
      });
      
    _controller.forward().then((_) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MatchRationaleScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF553722)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'CafeSense',
          style: TextStyle(
            color: Color(0xFF553722),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80'),
            ),
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: _controller.value,
                          strokeWidth: 4,
                          backgroundColor: const Color(0xFFD4C3BA).withOpacity(0.3),
                          color: const Color(0xFF553722),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.soup_kitchen, size: 40, color: Color(0xFF553722)),
                          const SizedBox(height: 8),
                          Text(
                            '${(_controller.value * 92).toInt()}%',
                            style: const TextStyle(
                              color: Color(0xFF553722),
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 48),
                const Text(
                  'Đang giải mã hương vị...',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Phân tích hồ sơ vị giác cá nhân và kết nối với những hạt cà phê thủ công tinh túy nhất.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6D5B4F),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 48),
                LinearProgressIndicator(
                  value: _controller.value,
                  backgroundColor: const Color(0xFFD4C3BA).withOpacity(0.3),
                  color: const Color(0xFF553722),
                ),
                const SizedBox(height: 48),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildFloatingTag('CITRUS NOTES'),
                    _buildTextTag('LIGHT ROAST'),
                    _buildFloatingTag('ALTITUDE 1800M'),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomBottomNav(currentIndex: 1, onTap: (index) {
              if (index != 1) {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => HomePage(initialIndex: index)), (route) => false);
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF3B565A).withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }

  Widget _buildTextTag(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(label, style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }
}
