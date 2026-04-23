import 'package:post_test/app/utils/helpers/result.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';

// ignore: one_member_abstracts
abstract interface class FeedRepository {
  Future<Result<List<Post>>> fetchPost();
}
