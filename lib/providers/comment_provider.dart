import 'dart:async';
import 'dart:core';

import 'package:blog_app/models/comments.dart';
import 'package:blog_app/utils/json_placeholder_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blog_app/utils/api_response.dart';

class CommentsAsyncNotifier extends FamilyAsyncNotifier<List<Comment>, int> {
  @override
  FutureOr<List<Comment>> build(int postId) async {
    print('CommentsAsync notifier loading comments for post $postId');
    final response = await JSONPlaceholderService.getComments(postId);
    return switch (response) {
      ApiSuccess<List<Comment>>(data: final comments) => () {
        print('Comments loaded successfully: ${comments.length} comments');
        return comments;
      }(),
      ApiError<List<Comment>>(message: final message, type: final type) => () {
        print('Failed to load comments for post #$postId: $message');
        throw switch (type) {
          NetworkErrorType.notFound => Exception(
            'Comments for post $postId not found',
          ),
          NetworkErrorType.noConnection => Exception(
            'No connection to load comments',
          ),
          _ => Exception("Failed to load comments: $message"),
        };
      }(),
    };
  }
}

final commentsProvider =
    AsyncNotifierProvider.family<CommentsAsyncNotifier, List<Comment>, int>(() {
      return CommentsAsyncNotifier();
    });
