import 'package:flutter_application_1/data/models/post.dart';
import 'package:flutter_application_1/data/repositories/post_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FeedNotifier extends StateNotifier<List<Post>> {
  final PostRepository _postRepository;
  FeedNotifier(this._postRepository) : super([]) {
    _fetchPosts();
  }

  Future<void> _fetchPosts() async {
    await Future.delayed(const Duration(seconds: 1));
    state = mockPosts;
  }

  final mockPosts = List.generate(10, (index) {
    return Post(
      postId: index,
      authorId: index,
      authorUsername: 'user_$index',
      content: 'Đây là bài viết số $index 🚀',
      postType: 'post',
      parentPostId: index,
      mediaUrls: ['https://picsum.photos/400/300?random=$index'],
      hashtags: [],
      likesCount: index * 5,
      createdAt: DateTime.now().subtract(Duration(minutes: index * 10)),
      commentsCount: 10,
      sharesCount: 10,
      decayScore: 10,
      updatedAt: DateTime.now(),
    );
  });
  void likePost(int postId) {
    state = state.map((post) {
      if (post.postId == postId) {
        return Post(
          postId: post.postId,
          authorId: post.authorId,
          authorUsername: post.authorUsername,
          content: post.content,
          postType: post.postType,
          parentPostId: post.parentPostId,
          mediaUrls: post.mediaUrls,
          hashtags: post.hashtags,
          likesCount: post.likesCount + 1,
          createdAt: post.createdAt,
          commentsCount: post.commentsCount,
          sharesCount: post.sharesCount,
          decayScore: post.decayScore,
          updatedAt: post.updatedAt,
        );
      }
      return post;
    }).toList();
  }

  Future<Post> createPost(PostRequest request) async {
    final res = await _postRepository.createPost(request);
    state = [...state, res];
    return res;
  }

  // PostRequest converPostToRequest(Post post) {
  //   return PostRequest(
  //     content: post.content,
  //     mediaUrls: post.mediaUrls,
  //     hashtags: post.hashtags,
  //   );
  // }

  void loadPosts() {
    state = mockPosts;
  }
}

final feedProvider = StateNotifierProvider<FeedNotifier, List<Post>>((ref) {
  return FeedNotifier(ref.read(postRepositoryProvider));
});
