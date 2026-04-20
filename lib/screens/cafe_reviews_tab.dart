import 'package:flutter/material.dart';
import 'write_review_screen.dart';

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 24, bottom: 100, left: 24, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRatingCard(),
          const SizedBox(height: 48),
          const Text(
            'Nhật ký khách hàng',
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          _buildReviewItem1(),
          const SizedBox(height: 32),
          _buildReviewItem2(),
          const SizedBox(height: 32),
          _buildReviewItem3(),
          const SizedBox(height: 48),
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
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WriteReviewScreen()),
                );
              },
              child: const Text('Chia sẻ cảm nhận', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingCard() {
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
            'Cảm nhận khách\nhàng',
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Dựa trên 842 trải nghiệm được chọn lọc',
            style: TextStyle(color: Color(0xFF6D5B4F), fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text(
                '4.8',
                style: TextStyle(
                  color: Color(0xFF553722),
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(5, (index) => Icon(
                      index < 4 ? Icons.star : Icons.star_half,
                      color: const Color(0xFF553722),
                      size: 20,
                    )),
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildWhiteChip('KHÔNG GIAN YÊN TĨNH'),
              _buildWhiteChip('HẠT RANG THỦ CÔNG'),
              _buildWhiteChip('HƯƠNG GỖ SỒI'),
              _buildWhiteChip('BARISTA CHUYÊN NGHIỆP'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildWhiteChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF553722),
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildReviewerInfoRow({required String name, required String title, required String avatarUrl, required int rating}) {
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(avatarUrl),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: Color(0xFF553722),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(color: Color(0xFF6D5B4F), fontSize: 10, letterSpacing: 1, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Row(
          children: List.generate(5, (index) => Icon(
            index < rating ? Icons.star : Icons.star_border,
            color: const Color(0xFFC4B8AD),
            size: 14,
          )),
        ),
      ],
    );
  }

  Widget _buildReviewItem1() {
    return Column(
      children: [
        _buildReviewerInfoRow(
          name: 'Eleanor Thorne',
          title: 'NGƯỜI YÊU CÁI ĐẸP • T10 2023',
          avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&q=80',
          rating: 5,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '"Cách ánh sáng ban mai chiếu lên những chiếc ghế nhung khi mùi hương cà phê Ethiopia vừa xay ngập tràn không gian—nó không chỉ là cà phê, đó là một sự chuyển hóa diệu kỳ."',
                style: TextStyle(
                  color: Color(0xFF553722),
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network('https://images.unsplash.com/photo-1541167760496-1628856ab772?w=500&q=80', height: 120, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network('https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=500&q=80', height: 120, fit: BoxFit.cover),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem2() {
    return Column(
      children: [
        _buildReviewerInfoRow(
          name: 'Julian De Marco',
          title: 'CHUYÊN GIA CÀ PHÊ • T9 2023',
          avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&q=80',
          rating: 4,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFEFECE9),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Text(
            'Chính xác trong từng lần rót. Lựa chọn pour-over của họ là vô đối. Tôi đã thử Hacienda Esmeralda và hương hoa nhài cùng cam quýt cực kỳ rõ nét. Một thánh đường cho những người uống cà phê nghiêm túc.',
            style: TextStyle(
              color: Color(0xFF553722),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem3() {
    return Column(
      children: [
        _buildReviewerInfoRow(
          name: 'Marcus Chen',
          title: 'DU MỤC KỸ THUẬT SỐ • T8 2023',
          avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80',
          rating: 5,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F3F0),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('99', style: TextStyle(color: const Color(0xFFD4C3BA).withOpacity(0.5), fontSize: 64, fontFamily: 'Noto Serif', height: 0.5)),
              const Text(
                'The perfect silence of a mid-week afternoon here is the best luxury I\'ve found in this city.',
                style: TextStyle(
                  color: Color(0xFF553722),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
