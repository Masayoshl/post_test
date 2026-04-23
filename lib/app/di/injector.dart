import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_test/app/const/env.dart';
import 'package:post_test/core/network/dio_factory.dart';
import 'package:post_test/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:post_test/features/feed/domain/repositories/feed_repository.dart';

class AppInjector extends StatelessWidget {
  const AppInjector({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dio = DioFactory.create(baseUrl: Env.apiBaseUrl);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<FeedRepository>(
          create: (context) => FeedRepositoryImpl(dio: dio),
        ),
      ],
      child: child,
    );
  }
}
