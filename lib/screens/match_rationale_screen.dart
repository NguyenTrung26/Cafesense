import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';

import 'home_page.dart';

class MatchRationaleScreen extends StatelessWidget {
  const MatchRationaleScreen({Key? key}) : super(key: key);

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
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 120),
            child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF553722), width: 4),
                  ),
                ),
                Column(
                  children: [
                    const Text('94%', style: TextStyle(color: Color(0xFF553722), fontSize: 40, fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF553722),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text('ĐIỂM TƯƠNG\nTHÍCH', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 8, letterSpacing: 1, height: 1.2)),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Artisan Rituals Cafe',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF553722),
                fontSize: 32,
                fontFamily: 'Noto Serif',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Trí tuệ nhân tạo của chúng tôi đã tính toán sự phù hợp này dựa trên gu pha chế cá nhân của bạn.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6D5B4F),
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 48),
            _buildSpaceMatchCard(),
            const SizedBox(height: 24),
            _buildFlavorMatchCard(),
            const SizedBox(height: 24),
            _buildUtilityMatchCard(),
          ],
        ),
          ),
          CustomBottomNav(currentIndex: 1, onTap: (index) {
            if (index != 1) {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => HomePage(initialIndex: index)), (route) => false);
            }
          }),
        ],
      ),
    );
  }

  Widget _buildSpaceMatchCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.auto_awesome, color: Color(0xFF553722), size: 24),
                  SizedBox(width: 8),
                  Text('Sự phù hợp không\ngian', style: TextStyle(color: Color(0xFF553722), fontSize: 20, fontWeight: FontWeight.bold, height: 1.2)),
                ],
              ),
              const Text('98%', style: TextStyle(color: Color(0xFF553722), fontSize: 28, fontFamily: 'Noto Serif')),
            ],
          ),
          const SizedBox(height: 16),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 14, height: 1.5),
              children: [
                TextSpan(text: 'Đồng bộ với tâm trạng hiện tại: '),
                TextSpan(text: 'Tập trung sâu', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF553722))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('MỨC ĐỘ ỒN', style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 10, letterSpacing: 1)),
              Text('YÊN TĨNH NHƯ THƯ VIỆN', style: TextStyle(color: Color(0xFF553722), fontSize: 10, letterSpacing: 1, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFD4C3BA).withOpacity(0.5),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF553722),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const Expanded(flex: 2, child: SizedBox()),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Địa điểm này có lớp đệm tiêu âm nhung dày và "khu vực yên tĩnh" được thực thi nghiêm ngặt, phản ánh sở thích của bạn về môi trường tập trung cao độ khi bạn đang ở tâm trạng "Tập trung sâu".',
            style: TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlavorMatchCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.coffee, color: Color(0xFF553722), size: 24),
                  SizedBox(width: 8),
                  Text('Đồng bộ hương vị', style: TextStyle(color: Color(0xFF553722), fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              const Text('89%', style: TextStyle(color: Color(0xFF553722), fontSize: 28, fontFamily: 'Noto Serif')),
            ],
          ),
          const SizedBox(height: 16),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 14, height: 1.5),
              children: [
                TextSpan(text: 'Gu rang: '),
                TextSpan(text: 'Sáng-Vừa kiểu Bắc Âu', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF553722))),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _buildBubble('High', 'ĐỘ CHUA', -60, -40),
                  _buildBubble('Tea', 'THỂ CHẤT', 50, -30),
                  _buildBubble('Honey', 'ĐỘ NGỌT', -50, 60),
                  _buildBubble('Washed', 'SƠ CHẾ', 60, 50),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(color: const Color(0xFFEAE8E5).withOpacity(0.5), shape: BoxShape.circle),
                  ),
                  Positioned(top: 80, left: 100, child: Container(width: 24, height: 24, decoration: BoxDecoration(color: const Color(0xFFEAE8E5).withOpacity(0.5), shape: BoxShape.circle))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Artisan Rituals chuyên về các giống cà phê Ethiopia di sản. Lịch sử gần đây của bạn cho thấy sự ưa chuộng 78% đối với các loại cà phê sơ chế ướt (washed) mang hương hoa nhài, vốn chiếm 60% vòng xoay thực đơn theo mùa hiện tại của họ.',
            style: TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(String title, String subtitle, double offsetX, double offsetY) {
    return Transform.translate(
      offset: Offset(offsetX, offsetY),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(subtitle, style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 8, letterSpacing: 1)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFEAE8E5)),
            ),
            child: Text(title, style: const TextStyle(color: Color(0xFF553722), fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildUtilityMatchCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F3F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.dashboard_customize_outlined, color: Color(0xFF553722), size: 24),
                  SizedBox(width: 8),
                  Text('Điểm tiện ích', style: TextStyle(color: Color(0xFF553722), fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              const Text('95%', style: TextStyle(color: Color(0xFF553722), fontSize: 28, fontFamily: 'Noto Serif')),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Các yêu cầu thiết yếu cho công việc của bạn.',
            style: TextStyle(
              color: Color(0xFF6D5B4F),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildUtilityChip(Icons.power, 'Ổ CẮM ĐIỆN +++'),
              _buildUtilityChip(Icons.wifi, 'WIFI 1GBPS'),
              _buildUtilityChip(Icons.chair_alt, 'GHẾ CÔNG THÁI HỌC'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUtilityChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEAE8E5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF553722)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Color(0xFF553722), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ],
      ),
    );
  }
}
