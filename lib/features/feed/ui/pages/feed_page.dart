import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_test/features/feed/controller/feed_cubit.dart';
import 'package:post_test/features/feed/ui/widgets/feed_body.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<FeedCubit>().fetchPosts());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text('Feed'),
          ),
          FeedBody(),
        ],
      ),
    );
  }
}
