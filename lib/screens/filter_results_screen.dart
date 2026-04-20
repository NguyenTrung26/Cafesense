import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'cafe_detail_screen.dart';

import 'home_page.dart';

class FilterResultsScreen extends StatelessWidget {
  final bool isEmpty;
  
  const FilterResultsScreen({Key? key, this.isEmpty = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.tune, color: Color(0xFF553722)),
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
        children: [
          isEmpty ? _buildEmptyState(context) : _buildResultsState(context),
          CustomBottomNav(currentIndex: 0, onTap: (index) {
            if (index != 0) {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => HomePage(initialIndex: index)), (route) => false);
            }
          }),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.coffee_maker_outlined, size: 80, color: const Color(0xFFD4C3BA).withOpacity(0.5)),
              ),
              Positioned(
                bottom: -16,
                left: 24,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAE8E5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('KHÔNG TÌM THẤY', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 10, letterSpacing: 1)),
                ),
              ),
              Positioned(
                top: -16,
                right: -16,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF2DDD1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.search_off, color: Color(0xFF553722)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          const Text(
            'Một buổi sáng yên tĩnh...',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 24,
              fontFamily: 'Noto Serif',
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ngay cả một nhà giả kim đôi khi cũng tìm thấy một bình rỗng. Bộ lọc hiện tại của bạn hơi tinh tế so với bộ sưu tập hiện tại của chúng tôi.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF553722),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Đặt lại bộ lọc', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 48),
          const Text(
            'Trong khi bạn ở đây, hãy xem xét\nnhững lựa chọn yêu thích này',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 24),
          _buildPromoItem(
            'ĐƯỢC ĐÁNH GIÁ CAO NHẤT',
            'Midnight Velvet',
            'Ghi chú của sô cô la đen và...',
            'https://images.unsplash.com/photo-1559525839-b184a4d698c7?w=200&q=80',
          ),
          const SizedBox(height: 16),
          _buildPromoItem(
            'LỰA CHỌN CỦA NGHỆ NHÂN',
            'Golden Bloom',
            'Cam quýt và hoa tươi sáng...',
            'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=200&q=80',
          ),
        ],
      ),
    );
  }

  Widget _buildPromoItem(String tag, String title, String subtitle, String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(imageUrl, width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B565A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 8, letterSpacing: 1)),
                ),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(color: Color(0xFF553722), fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsState(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildActiveFilterChip('Giá'),
                const SizedBox(width: 8),
                _buildActiveFilterChip('Không gian'),
                const SizedBox(width: 8),
                _buildActiveFilterChip('Wi-Fi'),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAE8E5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Đặt lại', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 12)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('TÌM THẤY 12 ĐỊA ĐIỂM', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 10, letterSpacing: 1.5)),
                  SizedBox(height: 4),
                  Text('Your Perfect Brews', style: TextStyle(color: Color(0xFF553722), fontSize: 24, fontFamily: 'Noto Serif', fontWeight: FontWeight.bold)),
                ],
              ),
              const Icon(Icons.sort, color: Color(0xFF6D5B4F)),
            ],
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen()));
            },
            child: _buildFeaturedResultCard(),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
            child: _buildCompactResultCard(
              title: 'Velvet Roast',
              subtitle: '\$\$ • 0.4 miles away',
              match: '94%',
              imageUrl: 'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=500&q=80',
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
            child: _buildCompactResultCard(
              title: 'Obsidian Brew',
              subtitle: '\$\$\$ • 1.2 miles away',
              match: '91%',
              imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500&q=80',
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const CafeDetailScreen())); },
            child: _buildHorizontalCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF553722),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
          const SizedBox(width: 4),
          const Icon(Icons.close, color: Colors.white, size: 14),
        ],
      ),
    );
  }

  Widget _buildFeaturedResultCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
            child: Image.network(
              'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAE8E5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text('98% Phù hợp', style: TextStyle(color: Color(0xFF553722), fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    const Icon(Icons.bookmark_border, color: Color(0xFF553722)),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'The Gilded Bean',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 28,
                    fontFamily: 'Noto Serif',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Một nơi trú ẩn cho công việc tập trung với cà phê rang tại nhà từ hạt đơn nguồn và khu vực yên tĩnh như thư viện.',
                  style: TextStyle(
                    color: Color(0xFF6D5B4F),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildIconLabel(Icons.wifi, 'NHANH'),
                    const SizedBox(width: 16),
                    _buildIconLabel(Icons.volume_off, 'YÊN TĨNH'),
                    const SizedBox(width: 16),
                    _buildIconLabel(Icons.power, 'Ổ CẮM'),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF553722),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text('Xem', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconLabel(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF553722)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 8)),
      ],
    );
  }

  Widget _buildCompactResultCard({required String title, required String subtitle, required String match, required String imageUrl}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                child: Image.network(
                  imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text('$match Phù hợp', style: const TextStyle(color: Color(0xFF553722), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Color(0xFF553722), fontSize: 20, fontFamily: 'Noto Serif', fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 12)),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Icon(Icons.wifi, size: 16, color: Color(0xFF553722)),
                        SizedBox(width: 8),
                        Icon(Icons.power, size: 16, color: Color(0xFF553722)),
                        SizedBox(width: 8),
                        Icon(Icons.local_cafe, size: 16, color: Color(0xFF553722)),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.bookmark_border, color: Color(0xFF553722)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network('https://images.unsplash.com/photo-1525648199074-cee30ba79a4a?w=200&q=80', width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Flora & Foam', style: TextStyle(color: Color(0xFF553722), fontSize: 16, fontWeight: FontWeight.bold)),
                    const Text('89%', style: TextStyle(color: Color(0xFF553722), fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Best for: Creative\nBrainstorming', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 10, height: 1.2)),
                    const Text('PHÙ HỢP', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 8, letterSpacing: 1)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildSmallChip('CITRUS\nNOTES'),
                    const SizedBox(width: 4),
                    _buildSmallChip('GARDEN\nVIEW'),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFF553722)),
        ],
      ),
    );
  }

  Widget _buildSmallChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF2DDD1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: const TextStyle(color: Color(0xFF553722), fontSize: 8), textAlign: TextAlign.center),
    );
  }
}
