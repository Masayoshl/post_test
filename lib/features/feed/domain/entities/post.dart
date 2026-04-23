class Post {
  const Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.content,
  });

  final int userId;
  final int id;
  final String title;
  final String content;
}

extension PostX on Post {
  String get userLabel => 'User ID $userId';
  String get hashId => '#$id';
}
