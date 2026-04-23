import 'package:flutter_test/flutter_test.dart';
import 'package:post_test/features/feed/controller/feed_cubit.dart';
import '../../fakes/fake_feed_repository.dart';

void main() {
  group('FeedCubit', () {
    test('initial state is FeedLoading', () {
      // Arrange
      const repository = FakeFeedRepository();
      final cubit = FeedCubit(repository: repository);

      // Assert
      expect(cubit.state, isA<FeedLoading>());
    });

    test('emits FeedLoaded when fetch succeeds', () async {
      // Arrange
      const repository = FakeFeedRepository();
      final cubit = FeedCubit(repository: repository);

      // Act
      await cubit.fetchPosts();

      // Assert
      expect(cubit.state, isA<FeedLoaded>());
      final loadedState = cubit.state as FeedLoaded;
      expect(loadedState.posts.first.title, 'Title');
    });

    test('emits FeedError when fetch fails', () async {
      // Arrange
      const repository = FakeFeedRepository(shouldFail: true);
      final cubit = FeedCubit(repository: repository);

      // Act
      await cubit.fetchPosts();

      // Assert
      expect(cubit.state, isA<FeedError>());
      final errorState = cubit.state as FeedError;
      expect(errorState.message, contains('Test Network Error'));
    });
  });
}
