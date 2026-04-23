import 'package:flutter/material.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    required this.post,
    this.onPostPressed,
    super.key,
  });

  final Post post;
  final VoidCallback? onPostPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(12);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(
          color: theme.colorScheme.surfaceContainer,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPostPressed,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            spacing: 12,
            children: [
              _PostCardHeader(post: post),
              _PostCardBody(post: post),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostCardHeader extends StatelessWidget {
  const _PostCardHeader({
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            post.userId.toString(),
            style: theme.textTheme.labelSmall,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          post.userLabel,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
        const Spacer(),
        Text(
          post.hashId,
          style: theme.textTheme.labelSmall,
        ),
      ],
    );
  }
}

class _PostCardBody extends StatelessWidget {
  const _PostCardBody({
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          post.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Text(
          post.content,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
