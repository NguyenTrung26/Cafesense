import 'package:flutter/material.dart';

class MenuTab extends StatelessWidget {
  const MenuTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 24, bottom: 80, left: 24, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroHeader(),
          const SizedBox(height: 32),
          _buildMenuItem(
            title: 'Ethiopian Yirgacheffe V60',
            price: '\$7.50',
            description: 'Floral notes of jasmine and hibiscus with a clean, tea-like finish. Expertly hand-poured at 92°C for peak aromatic expression.',
            chips: ['LIGHT ROAST', 'CITRUS'],
            chipColor: const Color(0xFFD4E9E2),
            imageUrl: 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80',
          ),
          const SizedBox(height: 32),
          _buildMenuItem(
            title: 'Velvet Espresso',
            price: '\$4.50',
            description: 'Our signature house blend. Syrupy body with deep chocolate undertones and a lingering roasted hazelnut sweetness.',
            chips: ['HOUSE BLEND', 'DARK CHOCOLATE'],
            chipColor: const Color(0xFFD4E9E2),
            imageUrl: 'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=500&q=80',
          ),
          const SizedBox(height: 32),
          _buildMenuItem(
            title: 'Bánh sừng bò hạnh nhân',
            price: '\$6.25',
            description: 'Twice-baked buttery pastry filled with rich almond frangipane and topped with toasted slivers and a dusting of snow.',
            chips: ['BAKERY', 'FRESHLY BAKED'],
            chipColor: const Color(0xFFF2DDD1),
            imageUrl: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500&q=80',
          ),
          const SizedBox(height: 32),
          _buildMenuItem(
            title: 'Ly gốm thủ công',
            price: '\$32.00',
            description: 'Limited edition stoneware mug by local artisan Elara Stone. Tactile, organic finish designed for the perfect grip.',
            chips: ['MERCHANDISE', 'LIMITED RUN'],
            chipColor: const Color(0xFFEAE8E5),
            imageUrl: 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=500&q=80',
          ),
        ],
      ),
    );
  }

  Widget _buildHeroHeader() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: const Color(0xFF553722),
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1461023058943-07cb124dfdf2?w=500&q=80'),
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
                  Color(0xFF553722).withOpacity(0.9),
                  Color(0xFF553722).withOpacity(0.1),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B565A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('LỰA CHỌN ĐẶC SẮC', style: TextStyle(color: Colors.white, fontSize: 10, letterSpacing: 1)),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Nghi Thức Thủ Công',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required String title,
    required String price,
    required String description,
    required List<String> chips,
    required Color chipColor,
    required String imageUrl,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            imageUrl,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF553722),
                  fontSize: 24,
                  fontFamily: 'Noto Serif',
                ),
              ),
            ),
            Text(
              price,
              style: const TextStyle(
                color: Color(0xFF6D5B4F),
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          description,
          style: TextStyle(
            color: const Color(0xFF553722).withOpacity(0.8),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: chips.map((chip) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: chipColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                chip,
                style: const TextStyle(
                  color: Color(0xFF2D4B54),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )).toList(),
        ),
      ],
    );
  }
}
