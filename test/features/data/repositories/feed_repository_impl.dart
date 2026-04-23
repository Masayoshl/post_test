import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:post_test/features/feed/data/repositories/feed_repository_impl.dart';

import '../../../fakes/fake_adapter.dart';

void main() {
  group('FeedRepositoryImpl', () {
    test('returns Success and maps data when dio succeeds', () async {
      // Arrange
      const fakeAdapter = FakeAdapter();
      final dio = Dio()..httpClientAdapter = fakeAdapter;
      final repository = FeedRepositoryImpl(dio: dio);

      //Act
      final result = await repository.fetchPost();

      //Assert
      expect(result.isSuccess, true);
      expect(result.orNull?.first.title, 'Test');
    });

    test('returns Failure when dio throws an exception', () async {
      // Arrange
      const fakeAdapter = FakeAdapter(shouldFail: true);
      final dio = Dio()..httpClientAdapter = fakeAdapter;
      final repository = FeedRepositoryImpl(dio: dio);

      //Act
      final result = await repository.fetchPost();

      //Assert
      expect(result.isError, true);
    });
  });
}
