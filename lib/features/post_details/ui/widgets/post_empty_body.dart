import 'package:flutter/widgets.dart';

class PostEmptyBody extends StatelessWidget {
  const PostEmptyBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Post not found'),
    );
  }
}
