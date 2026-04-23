import 'package:flutter/material.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/post_details/ui/widgets/post_empty_body.dart';
import 'package:post_test/features/post_details/ui/widgets/post_exists_body.dart';

class PostDetailsPage extends StatelessWidget {
  const PostDetailsPage({
    required this.id,
    this.post,
    super.key,
  });

  final int? id;
  final Post? post;

  @override
  Widget build(BuildContext context) {
    final appBarTitle = id != null ? 'Post #$id' : '';
    final post = this.post;

    final child = post == null ? const PostEmptyBody() : PostExistsBody(post: post);

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
      ),
      body: SafeArea(
        child: Padding(
          padding: const .symmetric(horizontal: 16),
          child: child,
        ),
      ),
    );
  }
}
