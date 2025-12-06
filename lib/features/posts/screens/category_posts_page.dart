import 'package:flutter/material.dart';
import 'post_detail_page.dart';
import '../../user/screens/user_profile_page.dart';

class CategoryPostsPage extends StatelessWidget {
  final String categoryName;
  final Color categoryColor;
  final String postCount;

  const CategoryPostsPage({
    super.key,
    required this.categoryName,
    required this.categoryColor,
    required this.postCount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            _buildHeader(),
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

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                categoryName,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: categoryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            postCount,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '다양한 주제의 글을 탐색해보세요',
            style: TextStyle(
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostList() {
    // 카테고리별 샘플 데이터
    final posts = _getCategoryPosts();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildPostCard(
            context,
            post['image']!,
            post['category']!,
            categoryColor,
            post['readTime']!,
            post['title']!,
            post['description']!,
            post['author']!,
            post['date']!,
            int.parse(post['views']!),
            int.parse(post['likes']!),
            int.parse(post['comments']!),
          ),
        );
      },
    );
  }

  List<Map<String, String>> _getCategoryPosts() {
    // 카테고리별 샘플 게시물 데이터
    switch (categoryName) {
      case '에세이':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&q=80',
            'category': '에세이',
            'readTime': '5분 읽기',
            'title': '새로운 시작을 위한 용기',
            'description': '우리들은 극복할 새로운 도전을 시작하는 방법에 대해 이야기합니다.',
            'author': '강지기',
            'date': '2025-01-20',
            'views': '1523',
            'likes': '234',
            'comments': '18',
          },
          {
            'image': 'https://images.unsplash.com/photo-1471107340929-a87cd0f5b5f3?w=800&q=80',
            'category': '에세이',
            'readTime': '4분 읽기',
            'title': '일상 속 작은 행복 찾기',
            'description': '바쁜 일상 속에서 놓치기 쉬운 소중한 순간들을 발견하는 방법',
            'author': '김행복',
            'date': '2025-01-19',
            'views': '892',
            'likes': '156',
            'comments': '12',
          },
        ];
      case '소설':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=800&q=80',
            'category': '소설',
            'readTime': '15분 읽기',
            'title': '카페에서 만난 그녀',
            'description': '비 오는 날 우연히 마주친 두 사람의 이야기',
            'author': '박작가',
            'date': '2025-01-18',
            'views': '2341',
            'likes': '412',
            'comments': '45',
          },
        ];
      case '기술':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800&q=80',
            'category': '기술',
            'readTime': '7분 읽기',
            'title': '프로그래밍 입문자를 위한 조언',
            'description': '처음 코딩을 시작하는 분들에 전하는 실용적인 팁과 마음가짐',
            'author': '박개발',
            'date': '2025-01-19',
            'views': '1342',
            'likes': '189',
            'comments': '24',
          },
          {
            'image': 'https://images.unsplash.com/photo-1555255707-c07966088b7b?w=800&q=80',
            'category': '기술',
            'readTime': '10분 읽기',
            'title': 'AI 시대의 개발자 역할',
            'description': '인공지능 시대에 개발자가 가져야 할 마인드셋과 역량',
            'author': '최테크',
            'date': '2025-01-17',
            'views': '2156',
            'likes': '298',
            'comments': '31',
          },
        ];
      case '여행':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
            'category': '여행',
            'readTime': '6분 읽기',
            'title': '여행에서 찾은 삶의 의미',
            'description': '낯선 곳에서의 경험이 어떻게 우리의 시야를 넓혀주는지',
            'author': '이여행',
            'date': '2025-01-18',
            'views': '2145',
            'likes': '312',
            'comments': '31',
          },
        ];
      case '요리':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1556911220-bff31c812dba?w=800&q=80',
            'category': '요리',
            'readTime': '8분 읽기',
            'title': '집에서 즐기는 이탈리안 요리',
            'description': '간단한 재료로 만드는 레스토랑 수준의 파스타 레시피',
            'author': '셰프김',
            'date': '2025-01-16',
            'views': '1876',
            'likes': '267',
            'comments': '28',
          },
        ];
      case '자기계발':
        return [
          {
            'image': 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800&q=80',
            'category': '자기계발',
            'readTime': '9분 읽기',
            'title': '아침 루틴으로 인생 바꾸기',
            'description': '성공한 사람들의 공통된 아침 습관과 실천 방법',
            'author': '정성공',
            'date': '2025-01-15',
            'views': '3421',
            'likes': '523',
            'comments': '42',
          },
        ];
      default:
        return [];
    }
  }

  Widget _buildPostCard(
    BuildContext context,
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
                
                // 하단 정보
                Row(
                  children: [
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
                    Row(
                      children: [
                        const Icon(Icons.visibility_outlined, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text('$views', style: const TextStyle(fontSize: 13, color: Colors.black54)),
                        const SizedBox(width: 12),
                        const Icon(Icons.favorite_border, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text('$likes', style: const TextStyle(fontSize: 13, color: Colors.black54)),
                        const SizedBox(width: 12),
                        const Icon(Icons.chat_bubble_outline, size: 16, color: Colors.black45),
                        const SizedBox(width: 4),
                        Text('$comments', style: const TextStyle(fontSize: 13, color: Colors.black54)),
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

