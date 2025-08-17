// Result type for safe parsing
import 'package:blog_app/models/author.dart';
import 'package:blog_app/models/comments.dart';
import 'package:blog_app/models/post.dart';

sealed class ParseResult<T> {
  const ParseResult();
}

class ParseSuccess<T> extends ParseResult<T> {
  final T data;
  final List<String> warnings;

  const ParseSuccess(this.data, {this.warnings = const []});
}

class ParseError<T> extends ParseResult<T> {
  final String message;
  final Map<String, dynamic> originalData;
  final List<String> fieldErrors;

  const ParseError({
    required this.message,
    required this.originalData,
    this.fieldErrors = const [],
  });
}

// Enhanced parsing service
class SafeJSONParser {
  static ParseResult<List<Post>> parsePosts(dynamic jsonData) {
    return switch (jsonData) {
      List<dynamic> list => () {
        final List<Post> posts = [];
        final List<String> errors = [];
        final List<String> warnings = [];

        for (int i = 0; i < list.length; i++) {
          try {
            final post = Post.fromJson(list[i] as Map<String, dynamic>);
            posts.add(post);
          } catch (e) {
            errors.add('Failed to parse post at index $i: $e');
            warnings.add('Skipped invalid post at position $i');
          }
        }

        if (errors.length > list.length / 2) {
          return ParseError<List<Post>>(
            message:
                'Too many parsing errors (${errors.length}/${list.length})',
            originalData: {'posts': jsonData},
            fieldErrors: errors,
          );
        }

        return ParseSuccess(posts, warnings: warnings);
      }(),

      _ => ParseError<List<Post>>(
        message: 'Expected array of posts, got ${jsonData.runtimeType}',
        originalData: {'invalid_data': jsonData},
      ),
    };
  }

  static ParseResult<List<Comment>> parseComments(dynamic jsonData) {
    return switch (jsonData) {
      List<dynamic> list => () {
        final List<Comment> comments = [];
        final List<String> errors = [];
        final List<String> warnings = [];

        for (int i = 0; i < list.length; i++) {
          try {
            final comment = Comment.fromJson(list[i] as Map<String, dynamic>);
            comments.add(comment);
          } catch (e) {
            errors.add('Failed to parse comment at index $i: $e');
            warnings.add('Skipped invalid comment at position $i');
          }
        }

        if (errors.length > list.length / 2) {
          return ParseError<List<Comment>>(
            message:
                'Too many parsing errors (${errors.length}/${list.length})',
            originalData: {'comments': jsonData},
            fieldErrors: errors,
          );
        }

        return ParseSuccess(comments, warnings: warnings);
      }(),

      _ => ParseError<List<Comment>>(
        message: 'Expected array of comments, got ${jsonData.runtimeType}',
        originalData: {'invalid_data': jsonData},
      ),
    };
  }

  static ParseResult<Author> parseAuthor(dynamic jsonData) {
    return switch (jsonData) {
      Map<String, dynamic> authorMap => () {
        try {
          final author = Author.fromJson(authorMap);
          final warnings = <String>[];

          // Add warnings for missing optional fields
          if (!authorMap.containsKey('phone') || authorMap['phone'] == null) {
            warnings.add('Phone number not provided');
          }
          if (!authorMap.containsKey('website') ||
              authorMap['website'] == null) {
            warnings.add('Website not provided');
          }

          return ParseSuccess(author, warnings: warnings);
        } catch (e) {
          return ParseError<Author>(
            message: 'Failed to parse author: $e',
            originalData: authorMap,
          );
        }
      }(),

      _ => ParseError<Author>(
        message: 'Expected user object, got ${jsonData.runtimeType}',
        originalData: {'invalid_data': jsonData},
      ),
    };
  }

  static ParseResult<Post> parsePost(dynamic jsonData) {
    return switch (jsonData) {
      Map<String, dynamic> postMap => () {
        try {
          final post = Post.fromJson(postMap);
          final warnings = <String>[];

          return ParseSuccess(post, warnings: warnings);
        } catch (e) {
          return ParseError<Post>(
            message: 'Failed to parse author: $e',
            originalData: postMap,
          );
        }
      }(),

      _ => ParseError<Post>(
        message: 'Expected user object, got ${jsonData.runtimeType}',
        originalData: {'invalid_data': jsonData},
      ),
    };
  }
}
