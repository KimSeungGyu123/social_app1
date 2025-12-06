import 'package:flutter/material.dart';
import '../../posts/screens/post_detail_page.dart';

class UserProfilePage extends StatefulWidget {
  final String userName;
  final String userBio;
  final String location;
  final String website;
  final String joinDate;
  final int postCount;
  final int followerCount;
  final int followingCount;

  const UserProfilePage({
    super.key,
    required this.userName,
    this.userBio = '일상의 작은 경험을 글로 남기는 것을 좋아합니다. 누군가에게 작은 위로가 되길 바랍니다.',
    this.location = '서울, 대한민국',
    this.website = 'example.com',
    this.joinDate = '2024년 12월 가입',
    this.postCount = 12,
    this.followerCount = 48,
    this.followingCount = 32,
  });

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildProfileHeader(),
                    _buildTabs(),
                    _buildTabContent(),
                  ],
                ),
              ),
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
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(32),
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
        children: [
          // 프로필 사진
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey[200],
            child: Text(
              widget.userName.isNotEmpty ? widget.userName[0] : 'U',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 사용자 이름
          Text(
            widget.userName,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // 소개글
          Text(
            widget.userBio,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // 위치, 웹사이트, 가입일
          _buildInfoRow(Icons.location_on_outlined, widget.location),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.language, widget.website),
          const SizedBox(height: 8),
          _buildInfoRow(Icons.calendar_today_outlined, widget.joinDate),
          const SizedBox(height: 24),

          // 통계
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatItem('${widget.postCount}', '글'),
              const SizedBox(width: 40),
              _buildStatItem('${widget.followerCount}', '팔로워'),
              const SizedBox(width: 40),
              _buildStatItem('${widget.followingCount}', '팔로잉'),
            ],
          ),
          const SizedBox(height: 24),

          // 팔로우 버튼
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _isFollowing = !_isFollowing;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _isFollowing ? Colors.grey[300] : const Color(0xFF10B981),
                foregroundColor: _isFollowing ? Colors.black87 : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                elevation: 0,
              ),
              child: Text(
                _isFollowing ? '팔로잉' : '팔로우',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: const Color(0xFF10B981),
        unselectedLabelColor: Colors.black54,
        indicatorColor: const Color(0xFF10B981),
        indicatorWeight: 3,
        tabs: const [
          Tab(text: '글'),
          Tab(text: '소개'),
          Tab(text: '통계'),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          // 글 목록
          _buildPostCard(
            'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&q=80',
            '에세이',
            const Color(0xFFFF6B35),
            '5분 읽기',
            '새로운 시작을 위한 용기',
            '두려움을 극복하고 새로운 도전을 시작하는 방법에 대해 이야기합니다.',
            1523,
            234,
            18,
            '2025-01-20',
          ),
          const SizedBox(height: 16),
          _buildPostCard(
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
            '에세이',
            const Color(0xFFFF6B35),
            '4분 읽기',
            '일상 속 작은 행복 찾기',
            '바쁜 일상에서도 작은 행복을 발견하는 방법에 대해 이야기합니다.',
            1234,
            189,
            15,
            '2025-01-19',
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(
    String imageUrl,
    String category,
    Color categoryColor,
    String readTime,
    String title,
    String description,
    int views,
    int likes,
    int comments,
    String date,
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
              author: widget.userName,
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
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 180,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.image, size: 60, color: Colors.grey),
                          ),
                        );
                      },
                    )
                  : Container(
                      height: 180,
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
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                      const SizedBox(width: 10),
                      Text(
                        readTime,
                        style: const TextStyle(
                          fontSize: 12,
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
                      fontSize: 18,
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

                  // 통계
                  Row(
                    children: [
                      Icon(Icons.visibility_outlined, size: 16, color: Colors.black45),
                      const SizedBox(width: 4),
                      Text(
                        '$views',
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.favorite_border, size: 16, color: Colors.black45),
                      const SizedBox(width: 4),
                      Text(
                        '$likes',
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.chat_bubble_outline, size: 16, color: Colors.black45),
                      const SizedBox(width: 4),
                      Text(
                        '$comments',
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      const Spacer(),
                      Text(
                        date,
                        style: const TextStyle(fontSize: 13, color: Colors.black45),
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

