import 'package:flutter_test/flutter_test.dart';
import 'package:post_test/app/utils/helpers/result.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/feed/domain/repositories/feed_repository.dart';

class FakeFeedRepository implements FeedRepository {
  const FakeFeedRepository({
    this.shouldFail = false,
  });

  final bool shouldFail;

  @override
  Future<Result<List<Post>>> fetchPost() async {
    if (shouldFail) {
      return Result.failure(Exception('Test Network Error'));
    }

    return const Result.success([
      Post(id: 1, userId: 1, title: 'Title', content: 'Content'),
    ]);
  }
}
