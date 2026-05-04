import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/models/post.dart';
import 'package:flutter_application_1/presentation/providers/post_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostCard extends ConsumerWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Màu chữ
    const textColor = Colors.white;
    const subtitleColor = Colors.white70;

    return Container(
      // Margin tạo khoảng cách giữa các bài viết và cách lề 2 bên màn hình
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        // Màu nền của thẻ (sáng hơn màu nền app một chút để tạo độ nổi)
        color: const Color(0xFF151520),
        borderRadius: BorderRadius.circular(20), // Bo góc mềm mại
        // Hiệu ứng đổ bóng giúp thẻ như đang lơ lửng
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        // Viền siêu mỏng tạo viền highlight sắc nét mang hơi hướng iOS/Glassmorphism
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
      ),
      // Bọc ClipRRect để đảm bảo nội dung (như ảnh) không bị tràn ra khỏi góc bo
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              trailing: IconButton(
                icon: const Icon(Icons.more_horiz, color: textColor),
                onPressed: () {
                  ref.read(feedProvider.notifier).likePost(post.postId);
                },
              ),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF2A2A35),
                child: Icon(Icons.person, color: Colors.grey),
              ),
              title: Text(
                post.authorUsername,
                style: const TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                post.createdAt.toString(),
                style: const TextStyle(color: subtitleColor, fontSize: 12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                post.content,
                style: const TextStyle(color: textColor, fontSize: 15),
              ),
            ),
            const SizedBox(height: 8),
            // Ảnh bài viết
            Center(
              child: Image.network(
                post.mediaUrls.first,
                width: double.infinity,
                fit: BoxFit.cover, // Đảm bảo ảnh tràn viền ngang đẹp mắt
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Cụm Like, Comment, Share
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          ref.read(feedProvider.notifier).likePost(post.postId);
                        },
                        icon: const Icon(
                          Icons.favorite_border,
                          color: textColor,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.chat_bubble_outline,
                          color: textColor,
                        ),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_circle_up,
                          color: textColor,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  // Nút Bookmark bên phải
                  IconButton(
                    icon: const Icon(Icons.bookmark_border, color: textColor),
                    onPressed: () {
                      // Xử lý bookmark ở đây
                    },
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
