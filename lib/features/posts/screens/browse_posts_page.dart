import 'package:flutter/material.dart';
import 'post_detail_page.dart';
import '../../user/screens/user_profile_page.dart';

class BrowsePostsPage extends StatefulWidget {
  const BrowsePostsPage({super.key});

  @override
  State<BrowsePostsPage> createState() => _BrowsePostsPageState();
}

class _BrowsePostsPageState extends State<BrowsePostsPage> {
  String _selectedFilter = '인기글';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: SafeArea(
        child: Column(
          children: [
            // 상단 앱바
            _buildAppBar(context),
            
            // 검색바
            _buildSearchBar(),
            
            // 필터 버튼들
            _buildFilterButtons(),
            
            // 글 목록
            Expanded(
              child: _buildPostList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // 뒤로가기 버튼
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.black87,
                  size: 20,
                ),
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              '로그인',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 15,
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: const [
                Icon(Icons.edit, size: 18),
                SizedBox(width: 6),
                Text('글쓰기', style: TextStyle(fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '글 둘러보기',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '다양한 작가들의 흥미로운 이야기를 발견하세요',
            style: TextStyle(
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: '관심있는 주제를 검색해보세요...',
              hintStyle: const TextStyle(color: Colors.black38),
              prefixIcon: const Icon(Icons.search, color: Colors.black45),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('인기글', Icons.local_fire_department),
            const SizedBox(width: 12),
            _buildFilterChip('최신글', Icons.access_time),
            const SizedBox(width: 12),
            _buildFilterChip('팔로잉', Icons.people),
            const SizedBox(width: 12),
            _buildFilterChip('추천', Icons.star),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    final isSelected = _selectedFilter == label;
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isSelected ? Colors.white : Colors.black87,
          ),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = label;
        });
      },
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFF10B981),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      showCheckmark: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? const Color(0xFF10B981) : Colors.grey[300]!,
        ),
      ),
    );
  }

  Widget _buildPostList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildPostCard(
          'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&q=80',
          '에세이',
          const Color(0xFFFF6B35),
          '5분 읽기',
          '새로운 시작을 위한 용기',
          '우리들은 극복할 새로운 도전을 시작하는 방법에 대해 이야기합니다. 누구나 자유롭게 어려움과...',
          '강지기',
          '2025-01-20',
          1523,
          234,
          18,
        ),
        const SizedBox(height: 20),
        _buildPostCard(
          'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800&q=80',
          '기술',
          const Color(0xFF3B82F6),
          '7분 읽기',
          '프로그래밍 입문자를 위한 조언',
          '처음 코딩을 시작하는 분들에 전하는 실용적인 팁과 마음가짐에 대해 이야기합니다. 완벽하지 않아도 ...',
          '박개발',
          '2025-01-19',
          1342,
          189,
          24,
        ),
        const SizedBox(height: 20),
        _buildPostCard(
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
          '여행',
          const Color(0xFF8B5CF6),
          '6분 읽기',
          '여행에서 찾은 삶의 의미',
          '낯선 곳에서의 경험이 어떻게 우리의 시야를 넓혀주는지에 대한 진솔한 이야기입니다. 여행은 단순...',
          '이여행',
          '2025-01-18',
          2145,
          312,
          31,
        ),
      ],
    );
  }

  Widget _buildPostCard(
    String imageUrl,
    String category,
    Color categoryColor,
    String readTime,
    String title,
    String description,
    String author,
    String date,
    int views,
    int likes,
    int comments,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PostDetailPage(
              imageUrl: imageUrl,
              category: category,
              categoryColor: categoryColor,
              readTime: readTime,
              title: title,
              content: description,
              author: author,
              likes: likes,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.image, size: 60, color: Colors.grey),
                        ),
                      );
                    },
                  )
                : Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.image, size: 60, color: Colors.grey),
                    ),
                  ),
          ),
          
          // 내용
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 카테고리 & 읽기 시간
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: categoryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: categoryColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      readTime,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // 제목
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                
                // 설명
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                
                // 하단 정보 (작성자, 통계)
                Row(
                  children: [
                    // 작성자 정보
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserProfilePage(
                              userName: author,
                            ),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.grey[300],
                            child: Text(
                              author[0],
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                author,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              Text(
                                date,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    
                    // 통계
                    Row(
                      children: [
                        const Icon(Icons.visibility_outlined, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text(
                          '$views',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.favorite_border, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text(
                          '$likes',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.chat_bubble_outline, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text(
                          '$comments',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}

