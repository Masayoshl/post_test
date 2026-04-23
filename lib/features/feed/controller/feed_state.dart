part of 'feed_cubit.dart';

@immutable
sealed class FeedState {}

final class FeedLoading extends FeedState {}

final class FeedLoaded extends FeedState {
  FeedLoaded(this.posts);
  final List<Post> posts;

  @override
  bool operator ==(Object other) => identical(this, other) || other is FeedLoaded && listEquals(other.posts, posts);

  @override
  int get hashCode => posts.hashCode;
}

final class FeedError extends FeedState {
  FeedError(this.message);
  final String message;
}
