import 'package:dio/dio.dart';

import 'package:post_test/app/utils/helpers/result.dart';
import 'package:post_test/features/feed/data/models/post_dto.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/feed/domain/repositories/feed_repository.dart';

class FeedRepositoryImpl implements FeedRepository {
  FeedRepositoryImpl({
    required Dio dio,
  }) : _dio = dio;

  final Dio _dio;

  static const _postPath = '/posts';

  @override
  Future<Result<List<Post>>> fetchPost() async {
    try {
      final response = await _dio.get<List<dynamic>>(_postPath);

      final posts = response.data?.map((e) => PostDto.fromJson(e as Map<String, dynamic>).toDomain()).toList() ?? [];

      return Result.success(posts);
    } on DioException catch (e, st) {
      return Result.failure(e, st);
      // ignore: avoid_catches_without_on_clauses
    } catch (e, st) {
      return Result.failure(e, st);
    }
  }
}
