import 'dart:ui';
import 'package:flutter/material.dart';
import 'cafe_menu_tab.dart';
import 'cafe_reviews_tab.dart';

class CafeDetailScreen extends StatelessWidget {
  const CafeDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFFCF9F6),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 380.0,
                floating: false,
                pinned: true,
                backgroundColor: const Color(0xFFFCF9F6),
                iconTheme: const IconThemeData(color: Color(0xFF553722)),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800&q=80',
                        fit: BoxFit.cover,
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              const Color(0xFF553722),
                              const Color(0xFF553722).withOpacity(0.0),
                            ],
                            stops: const [0.0, 0.6],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 24,
                        bottom: 40,
                        right: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'EST. 2014 • MILAN, ITALY',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'The Alchemist\nAtelier',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: Container(
                    color: const Color(0xFFFCF9F6),
                    child: const TabBar(
                      indicatorColor: Color(0xFF553722),
                      labelColor: Color(0xFF553722),
                      unselectedLabelColor: Color(0xFF6D5B4F),
                      indicatorWeight: 3,
                      tabs: [
                        Tab(text: 'Tổng quan'),
                        Tab(text: 'Thực đơn'),
                        Tab(text: 'ĐÁNH GIÁ'),
                      ],
                    ),
                  ),
                ),
              ),
            ];
          },
          body: const TabBarView(
            children: [
              _OverviewTab(),
              MenuTab(),
              ReviewsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 24, bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildActionRow(),
          const SizedBox(height: 48),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Câu chuyện của\nchúng tôi',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 32,
                    fontFamily: 'Noto Serif',
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Được thành lập tại trung tâm quận Brera lịch sử của Milan, The Alchemist Atelier ra đời từ một nỗi ám ảnh duy nhất: tinh chỉnh quá trình chiết xuất cho đến khi cà phê trở thành một thứ gì đó thanh khiết hơn.',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Hành trình của chúng tôi không bắt đầu trong một quán cà phê, mà trong một phòng thí nghiệm nhỏ nơi người sáng lập của chúng tôi, Elena Rossi, đã dành nhiều năm để phân tích cấu trúc hóa học của quả cà phê.',
                  style: TextStyle(
                    color: const Color(0xFF553722).withOpacity(0.8),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 48),
          _buildImageCollage(),
          const SizedBox(height: 48),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Triết lý rang hạt',
                  style: TextStyle(
                    color: Color(0xFF553722),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Sustainability is the cornerstone of our existence. We partner directly with micro-lot farmers in Ethiopia and Colombia, ensuring that the hands that pick the fruit are as rewarded as those that serve the cup. Every harvest is a story of soil, altitude, and dedication.',
                  style: TextStyle(
                    color: const Color(0xFF553722).withOpacity(0.8),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                
                const SizedBox(height: 32),
                _buildDetailsCard(),
                
                const SizedBox(height: 24),
                _buildFlavorProfileCard(),
                
                const SizedBox(height: 24),
                _buildMapImage(),
                
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'TRẢI NGHIỆM',
                          style: TextStyle(
                            color: Color(0xFF6D5B4F),
                            fontSize: 10,
                            letterSpacing: 1.5,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Món đặc\ntrưng của\nnhà',
                          style: TextStyle(
                            color: Color(0xFF553722),
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      'Xem thực\nđơn đầy đủ',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF553722),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                _buildSignatureItem(
                  'Dự trữ Alchemist',
                  'Chiết xuất double-shot, liều lượng 18g',
                  '€4.50',
                  'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500&q=80',
                ),
                const SizedBox(height: 24),
                _buildSignatureItem(
                  'Cold Brew Nửa Đêm',
                  'Ủ lạnh 18 giờ, nạp nitơ',
                  '€6.00',
                  'https://images.unsplash.com/photo-1461023058943-07cb124dfdf2?w=500&q=80',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 60,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80'),
                    ),
                    Positioned(
                      left: 20,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&q=80'),
                      ),
                    ),
                    Positioned(
                      left: 40,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: const Color(0xFF553722),
                        child: const Text('+12', style: TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: Text(
                  'Được ghé thăm gần đây bởi những\nngười sành sỏi',
                  style: TextStyle(
                    color: const Color(0xFF6D5B4F),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildActionButton(Icons.bookmark_border, 'Lưu'),
              _buildActionButton(Icons.share, 'Chia sẻ'),
              _buildActionButtonPrimary(Icons.directions, 'Chỉ đường'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEAE8E5)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF553722)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Color(0xFF553722), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionButtonPrimary(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF553722),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.white),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
  
  Widget _buildImageCollage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80',
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=500&q=80',
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Chi tiết',
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          _buildDetailRow(Icons.access_time, 'Giờ mở cửa\nThứ 2 - Thứ 6: 07:00 - 19:00\nThứ 7 - CN: 08:00 - 20:00'),
          const SizedBox(height: 16),
          _buildDetailRow(Icons.location_on_outlined, 'Vị trí\nVia Brera, 12, 20121 Milano MI, Italy'),
          const SizedBox(height: 16),
          _buildDetailRow(Icons.phone_outlined, 'Liên hệ\n+39 02 1234 5678\nhello@alchemistatelier.it'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF553722)),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFlavorProfileCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF553722),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hương vị đặc trưng',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Đặc điểm hỗn hợp hạt theo mùa hiện tại',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildDarkChip('Hương Cam'),
              _buildDarkChip('Cacao Đậm'),
              _buildDarkChip('Quả Hạch'),
              _buildDarkChip('Mượt mà'),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildDarkChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _buildMapImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.network(
        'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=500&q=80',
        height: 240,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildSignatureItem(String title, String subtitle, String price, String imgUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            imgUrl,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF553722),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF6D5B4F),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          price,
          style: const TextStyle(
            color: Color(0xFF553722),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
