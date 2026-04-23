import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_test/features/feed/controller/feed_cubit.dart';
import 'package:post_test/features/feed/ui/widgets/feed_error_flow.dart';
import 'package:post_test/features/feed/ui/widgets/feed_loaded_flow.dart';
import 'package:post_test/features/feed/ui/widgets/feed_loading_flow.dart';

class FeedBody extends StatelessWidget {
  const FeedBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedCubit, FeedState>(
      builder: (context, state) {
        switch (state) {
          case FeedLoading():
            return const FeedLoadingFlow();
          case FeedError(:final message):
            return FeedErrorFlow(
              message: message,
              onRetry: context.read<FeedCubit>().fetchPosts,
            );

          case FeedLoaded(:final posts):
            return FeedLoadedFlow(posts: posts);
        }
      },
    );
  }
}
