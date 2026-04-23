import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:post_test/app/router/app_routes.dart';

import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/feed/ui/widgets/post_card.dart';

class FeedLoadedFlow extends StatelessWidget {
  const FeedLoadedFlow({
    required this.posts,
    super.key,
  });

  final List<Post> posts;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return SliverPadding(
      padding: .only(
        left: 16,
        right: 16,
        bottom: bottomPadding + 16,
      ),

      sliver: SliverList.separated(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return PostCard(
            post: post,
            onPostPressed: () => context.goNamed(
              AppRoutes.postDetailsName,
              pathParameters: {'id': post.id.toString()},
              extra: post,
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 8),
      ),
    );
  }
}
