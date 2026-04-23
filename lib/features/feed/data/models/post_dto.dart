// ignore_for_file: sort_constructors_first

import 'package:post_test/features/feed/domain/entities/post.dart';

class PostDto {
  const PostDto({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  final int userId;
  final int id;
  final String title;
  final String body;

  factory PostDto.fromJson(Map<String, dynamic> json) {
    return PostDto(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  Post toDomain() {
    return Post(userId: userId, id: id, title: title, content: body);
  }
}
