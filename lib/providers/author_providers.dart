import 'dart:async';

import 'package:blog_app/models/author.dart';
import 'package:blog_app/utils/api_response.dart';
import 'package:blog_app/utils/json_placeholder_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthorAsyncNotifier extends FamilyAsyncNotifier<Author, int> {
  @override
  FutureOr<Author> build(int authorId) async {
    print('AuthorAsync notifier loading$authorId');
    final response = await JSONPlaceholderService.getAuthor(authorId);
    return switch (response) {
      ApiSuccess<Author>(data: final author) => () {
        print('Author loaded successfully');
        return author;
      }(),
      ApiError<Author>(message: final message, type: final type) => () {
        print('Failed to load author #$authorId:$message');
        throw switch (type) {
          NetworkErrorType.notFound => Exception('Author $authorId not found'),
          NetworkErrorType.noConnection => Exception(
            'Author $authorId not found',
          ),
          _ => Exception("Failed to load  Author: $message"),
        };
      }(),
    };
  }
}

final authorProvider =
    AsyncNotifierProvider.family<AuthorAsyncNotifier, Author, int>(() {
      return AuthorAsyncNotifier();
    });

class AuthorsAsyncNotifier extends AsyncNotifier<List<Author>> {
  @override
  FutureOr<List<Author>> build() async {
    print('AuthorsAsync Notifier: Loading all Authors...');
    final response = await JSONPlaceholderService.getAuthorsWithErrorRecovery();
    return switch (response) {
      ApiSuccess<List<Author>>(data: final authors) => () {
        print('successfully loaded ${authors.length} authors');
        return authors;
      }(),
      ApiError<Author>(message: final message) => () {
        print('Failed to load authors $message');
        throw Exception("Failed to load  Authors: $message");
      }(),
      _ => throw Exception("Failed to get authors"),
    };
  }
}

final authorsProvider =
    AsyncNotifierProvider<AuthorsAsyncNotifier, List<Author>>(() {
      return AuthorsAsyncNotifier();
    });
