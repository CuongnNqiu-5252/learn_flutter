class Post {
  final int postId;
  final int authorId;
  final String authorUsername;
  final String content;
  final String postType;
  final int parentPostId;
  final List<String> mediaUrls;
  final List<String> hashtags;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final double decayScore;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    required this.postId,
    required this.authorId,
    required this.authorUsername,
    required this.content,
    required this.postType,
    required this.parentPostId,
    required this.mediaUrls,
    required this.hashtags,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.decayScore,
    required this.createdAt,
    required this.updatedAt,
  });

  static fromJson(Map<String, dynamic> json) {
    return Post(
      postId: json['id'] as int,
      authorId: json['author_id'] as int,
      authorUsername: json['author_username'] as String,
      content: json['content'] as String,
      postType: json['post_type'] as String,
      parentPostId: json['parent_post_id'] as int,
      mediaUrls: json['media_urls'] as List<String>,
      hashtags: json['hashtags'] as List<String>,
      likesCount: json['likes_count'] as int,
      commentsCount: json['comments_count'] as int,
      sharesCount: json['shares_count'] as int,
      decayScore: json['decay_score'] as double,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}
