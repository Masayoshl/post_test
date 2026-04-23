import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:post_test/features/feed/controller/feed_cubit.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/feed/domain/repositories/feed_repository.dart';
import 'package:post_test/features/feed/ui/pages/feed_page.dart';
import 'package:post_test/features/post_details/ui/pages/post_details_page.dart';

abstract class AppRoutes {
  static const String feed = '/';
  static const String postDetailsName = 'postDetails';
  static const String _postDetails = 'post/:id';

  static List<RouteBase> get routes {
    return [
      GoRoute(
        path: AppRoutes.feed,
        builder: (context, state) => BlocProvider(
          create: (context) => FeedCubit(repository: context.read<FeedRepository>()),
          child: const FeedPage(),
        ),

        routes: [
          GoRoute(
            name: postDetailsName,
            path: AppRoutes._postDetails,
            builder: (context, state) {
              final post = state.extra as Post?;
              final idParam = state.pathParameters['id'];
              final id = idParam != null ? int.tryParse(idParam) : null;

              return PostDetailsPage(
                id: id,
                post: post,
              );
            },
          ),
        ],
      ),
    ];
  }
}
