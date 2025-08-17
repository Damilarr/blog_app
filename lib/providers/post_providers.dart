import 'dart:async';

import 'package:blog_app/models/post.dart';
import 'package:blog_app/utils/api_response.dart';
import 'package:blog_app/utils/json_placeholder_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostsAsyncNotifier extends AsyncNotifier<List<Post>> {
  @override
  FutureOr<List<Post>> build() async {
    print('loading all posts');
    final response = await JSONPlaceholderService.getPosts();
    return switch (response) {
      ApiSuccess<List<Post>>(data: final posts) => () {
        print('successfully loaded ${posts.length} posts');
        return posts;
      }(),
      ApiError<List<Post>>(message: final message) => () {
        print('Failed to load posts $message');
        throw Exception("Failed to load  post: $message");
      }(),
    };
  }
}

final postsProvider = AsyncNotifierProvider<PostsAsyncNotifier, List<Post>>(() {
  return PostsAsyncNotifier();
});

class PostAsyncNotifier extends FamilyAsyncNotifier<Post, int> {
  @override
  FutureOr<Post> build(int postId) async {
    print('PostAsync notifier loading $postId');
    final response = await JSONPlaceholderService.getPost(postId);
    return switch (response) {
      ApiSuccess<Post>(data: final author) => () {
        print('Post loaded successfully');
        return author;
      }(),
      ApiError<Post>(message: final message, type: final type) => () {
        print('Failed to load author #$postId:$message');
        throw switch (type) {
          NetworkErrorType.notFound => Exception('Post $postId not found'),
          NetworkErrorType.noConnection => Exception('Post $postId not found'),
          _ => Exception("Failed to load  Post: $message"),
        };
      }(),
    };
  }
}

final postProvider = AsyncNotifierProvider.family<PostAsyncNotifier, Post, int>(
  () {
    return PostAsyncNotifier();
  },
);
