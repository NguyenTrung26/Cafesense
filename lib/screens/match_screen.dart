import 'dart:ui';
import 'package:flutter/material.dart';
import 'match_animation_screen.dart';
import 'cafe_detail_screen.dart';
import 'filter_screen.dart';
import 'match_animation_screen.dart';

class MatchScreen extends StatelessWidget {
  const MatchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 88, bottom: 100, left: 24, right: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LỰA CHỌN TINH TUYỂN',
                  style: TextStyle(
                    color: Color(0xFF6D5B4F),
                    fontSize: 12,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Gợi ý mỗi\nngày',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 48,
                    fontFamily: 'Noto Serif',
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'AI của chúng tôi đã phân tích khẩu vị của bạn để tìm ra những điểm đến lý tưởng nhất.',
                  style: TextStyle(
                    color: const Color(0xFF6D5B4F).withOpacity(0.8),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 32),
                
                // Top Match Card
                _buildTopMatchCard(context),
                const SizedBox(height: 24),
                
                // Second Match Card
                GestureDetector(
                  onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
                  child: _buildSecondMatchCard(),
                ),
                const SizedBox(height: 24),
                
                // Update profile prompt card
                _buildUpdateProfileCard(),
                const SizedBox(height: 48),
                
                // Similar places section
                const Text(
                  'Khám phá các\nquán tương tự',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 32,
                    fontFamily: 'Noto Serif',
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                
                GestureDetector(
                  onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
                  child: _buildSimilarCard(
                    title: 'Velvet Vault',
                    subtitle: 'CÔNG NGHIỆP • ĐẬM ĐÀ • 0.6 KM',
                    matchScore: '88%',
                    imageUrl: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500&q=80',
                  ),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
                  child: _buildSimilarCard(
                    title: 'Copper & Steam',
                    subtitle: 'HIỆN ĐẠI • TƯƠI SÁNG • 1.9 KM',
                    matchScore: '85%',
                    imageUrl: 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80',
                  ),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
                  child: _buildSimilarCard(
                    title: 'The Library Pour',
                    subtitle: 'CỔ ĐIỂN • YÊN TĨNH • 4 KM',
                    matchScore: '82%',
                    imageUrl: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=500&q=80',
                  ),
                ),
              ],
            ),
          ),
        ),

        // Translucent App Bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                height: 68 + MediaQuery.of(context).padding.top,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 10,
                  left: 24,
                  right: 24,
                  bottom: 10,
                ),
                color: const Color(0xFFFCF9F6).withOpacity(0.8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen())); },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                        child: const Icon(Icons.tune, color: Color(0xFF553722)),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'CafeSense',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF553722),
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: const Color(0xFFEAE8E5),
                      backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopMatchCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MatchAnimationScreen()),
        );
      },
      child: Container(
        height: 280,
        decoration: BoxDecoration(
        color: const Color(0xFF553722),
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1511920170033-f8396924c348?w=500&q=80'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  const Color(0xFF553722).withOpacity(0.9),
                  const Color(0xFF553722).withOpacity(0.2),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B2414),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '98% Phù hợp',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Text(
                      'LỰA CHỌN CỦA BTV',
                      style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildGlassChip('THỰC VẬT'),
                        const SizedBox(width: 8),
                        _buildGlassChip('TỐI GIẢN'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildGlassChip('NGHỆ NHÂN'),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
  
  Widget _buildGlassChip(String text) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          color: Colors.white.withOpacity(0.2),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondMatchCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFEBE6DF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '92%',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF553722)),
              ),
              Icon(Icons.auto_awesome, color: Color(0xFF553722)),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'The Gilded Bean',
            style: TextStyle(
              fontSize: 24,
              color: Color(0xFF553722),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Hoàn hảo cho sở thích rang vừa và những ly latte có kết cấu mượt mà như nhung của bạn.',
            style: TextStyle(
              color: const Color(0xFF553722).withOpacity(0.8),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500&q=80',
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateProfileCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF2DDD1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFF553722),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.coffee, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 16),
          const Text(
            'Phát hiện hương vị mới',
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'CẬP NHẬT HỒ SƠ ĐỂ NHẬN GỢI Ý TỐT HƠN',
            style: TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 10,
              letterSpacing: 1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimilarCard({
    required String title,
    required String subtitle,
    required String matchScore,
    required String imageUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  imageUrl,
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    matchScore,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF6D5B4F),
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
