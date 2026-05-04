import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/network/dio.dart';
import 'package:flutter_application_1/data/models/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class PostRepositoryInterface {
  Future<void> createPost(PostRequest request);
  Future<List<Post>> getPosts();
  Future<void> likePost(String postId);
}

class PostRequest {
  final String content;
  final List<String> hashtags;
  final List<String> mediaUrls;
  PostRequest({
    required this.content,
    required this.hashtags,
    required this.mediaUrls,
  });

  Map<String, dynamic> toJson() => {
    'content': content,
    'hashtags': hashtags,
    'mediaUrls': mediaUrls,
  };
}

class PostRepository implements PostRepositoryInterface {
  final Dio _dio;

  PostRepository({required Dio dio}) : _dio = dio;

  @override
  Future<void> likePost(String postId) async {
    try {
      await _dio.post('/posts/$postId/like');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to like post');
    }
  }

  @override
  Future<Post> createPost(PostRequest request) async {
    try {
      final response = await _dio.post('/posts', data: request.toJson());
      return Post.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to create post');
    }
  }

  @override
  Future<List<Post>> getPosts() async {
    try {
      final response = await _dio.get('/posts');
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to get posts');
    }
  }
}

final postRepositoryProvider = Provider((ref) {
  return PostRepository(dio: ref.read(dioProvider));
});
