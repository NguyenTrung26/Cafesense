import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'filter_results_screen.dart';

import 'home_page.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({Key? key}) : super(key: key);

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _priceRange = const RangeValues(60, 120);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF553722)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Bộ lọc',
          style: TextStyle(
            color: Color(0xFF553722),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Reset', style: TextStyle(color: Color(0xFF6D5B4F), fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Chọn tiêu chí phù hợp với bạn',
                      style: TextStyle(
                        color: Color(0xFF6D5B4F),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 3,
                      decoration: BoxDecoration(
                        color: const Color(0xFF553722),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSectionTitle(Icons.payments_outlined, 'Giá'),
                const SizedBox(height: 16),
                _buildPriceSection(),
                const SizedBox(height: 32),
                _buildSectionTitle(Icons.send_outlined, 'Khoảng cách'),
                const SizedBox(height: 16),
                _buildDistanceGrid(),
                const SizedBox(height: 32),
                _buildSectionTitle(Icons.coffee_maker_outlined, 'Tiện ích'),
                const SizedBox(height: 16),
                _buildAmenitiesWrap(),
                const SizedBox(height: 32),
                _buildSectionTitle(Icons.palette_outlined, 'Không gian'),
                const SizedBox(height: 16),
                _buildSpaceGrid(),
              ],
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 100, // Above bottom nav
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF553722),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                // Determine isEmpty status for demo (e.g. random or if price < 50 empty)
                // We'll show populated for now, you can toggle it via code
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FilterResultsScreen(isEmpty: false)),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tìm kiếm', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('?', style: TextStyle(color: Colors.white, fontSize: 12)),
                  )
                ],
              ),
            ),
          ),
          CustomBottomNav(currentIndex: 0, onTap: (index) {
            if (index != 0) {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => HomePage(initialIndex: index)), (route) => false);
            }
          }),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF553722)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF553722),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('30k', style: TextStyle(color: Color(0xFF553722), fontWeight: FontWeight.bold)),
              Text('150k+', style: TextStyle(color: Color(0xFF553722), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: const Color(0xFF553722),
              inactiveTrackColor: const Color(0xFFD4C3BA).withOpacity(0.5),
              thumbColor: const Color(0xFF553722),
              trackHeight: 4,
            ),
            child: RangeSlider(
              values: _priceRange,
              min: 30,
              max: 150,
              onChanged: (RangeValues values) {
                setState(() {
                  _priceRange = values;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildPriceButton('Bình\ndân', false)),
              const SizedBox(width: 8),
              Expanded(child: _buildPriceButton('Tầm\ntrung', true)),
              const SizedBox(width: 8),
              Expanded(child: _buildPriceButton('Cao\ncấp', false)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPriceButton(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF553722) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? null : Border.all(color: const Color(0xFFEAE8E5)),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF553722),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildDistanceGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 2.2,
      children: [
        _buildDistanceCard('DƯỚI', '1 km', true),
        _buildDistanceCard('KHOẢNG', '1 - 3 km', false),
        _buildDistanceCard('KHOẢNG', '3 - 5 km', false),
        _buildDistanceCard('TRÊN', '5 km', false),
      ],
    );
  }

  Widget _buildDistanceCard(String subtitle, String title, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF6D5B4F) : const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            subtitle,
            style: TextStyle(
              color: isSelected ? Colors.white.withOpacity(0.7) : const Color(0xFF6D5B4F).withOpacity(0.7),
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF553722),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenitiesWrap() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildAmenityChip(Icons.wifi, 'Wifi mạnh', false),
        _buildAmenityChip(Icons.power, 'Ổ cắm điện', true),
        _buildAmenityChip(Icons.directions_car, 'Chỗ để xe', false),
        _buildAmenityChip(Icons.ac_unit, 'Máy lạnh', false),
        _buildAmenityChip(Icons.smoke_free, 'Phòng không hút thuốc', false),
      ],
    );
  }

  Widget _buildAmenityChip(IconData icon, String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF2DDD1) : const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF553722)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF553722),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpaceGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.0,
      children: [
        _buildSpaceCard(
          'Yên tĩnh',
          'HỌC TẬP & LÀM VIỆC',
          'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=500&q=80',
          false,
        ),
        _buildSpaceCard(
          'Hiện đại',
          'TỐI GIẢN & TINH TẾ',
          'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80',
          true,
        ),
        _buildSpaceCard(
          'Cổ điển',
          'HOÀI NIỆM',
          'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500&q=80',
          false,
        ),
        _buildSpaceCard(
          'Sân vườn',
          'THOÁNG ĐÃNG',
          'https://images.unsplash.com/photo-1461023058943-07cb124dfdf2?w=500&q=80',
          false,
        ),
      ],
    );
  }

  Widget _buildSpaceCard(String title, String subtitle, String imageUrl, bool isSelected) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          if (isSelected)
            Positioned(
              top: 12,
              right: 12,
              child: const Icon(Icons.check_circle, color: Colors.white, size: 24),
            ),
          Positioned(
            left: 16,
            bottom: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
