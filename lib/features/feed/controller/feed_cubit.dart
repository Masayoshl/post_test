import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_test/app/utils/logger/logger.dart';
import 'package:post_test/features/feed/domain/entities/post.dart';
import 'package:post_test/features/feed/domain/repositories/feed_repository.dart';

part 'feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  FeedCubit({
    required FeedRepository repository,
  }) : _repository = repository,
       super(FeedLoading());

  final FeedRepository _repository;

  Future<void> fetchPosts() async {
    emit(FeedLoading());
    final result = await _repository.fetchPost();

    result.fold(
      onSuccess: (posts) {
        emit(FeedLoaded(posts));
      },
      onError: (error, stackTrace) {
        emit(FeedError(error.toString()));
        logger.e(error.toString());
      },
    );
  }
}
