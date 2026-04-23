import 'package:flutter/material.dart';

class FeedLoadingFlow extends StatelessWidget {
  const FeedLoadingFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: CircularProgressIndicator.adaptive(),
      ),
    );
  }
}
