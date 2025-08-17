import 'package:blog_app/models/author.dart';
import 'package:blog_app/models/comments.dart';
import 'package:blog_app/models/post.dart';
import 'package:blog_app/utils/api_response.dart';
import 'package:blog_app/utils/safe_parser.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class JSONPlaceholderService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<ApiResponse<T>> _get<T>(
    String endpoint,
    T Function(dynamic) parser,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final data = parser(jsonData);
        return ApiSuccess(
          data: data,
          headers: response.headers,
          statusCode: response.statusCode,
        );
      } else {
        return ApiError(
          message: 'HTTP ${response.statusCode}: ${response.reasonPhrase}',
          type: NetworkErrorType.serverError,
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiError(
        message: 'Network error: $e',
        type: NetworkErrorType.unknown,
        originalError: e,
      );
    }
  }

  static Future<ApiResponse<List<Post>>> getPosts() async {
    print('workingggg');
    return _get<List<Post>>('/posts', (jsonData) {
      print(jsonData);
      final parseResult = SafeJSONParser.parsePosts(jsonData);

      return switch (parseResult) {
        ParseSuccess<List<Post>>(data: final posts, warnings: final warnings) =>
          () {
            if (warnings.isNotEmpty) {
              print('⚠️ Parse warnings: ${warnings.join(', ')}');
            }
            return posts;
          }(),

        ParseError<List<Post>>(
          message: final message,
          fieldErrors: final errors,
        ) =>
          () {
            print('❌ Parse errors: ${errors.join(', ')}');
            throw FormatException('Failed to parse posts: $message');
          }(),
      };
    });
  }

  static Future<ApiResponse<List<Comment>>> getComments(int postId) async {
    return _get<List<Comment>>('/posts/$postId/comments', (jsonData) {
      print(jsonData);
      final parseResult = SafeJSONParser.parseComments(jsonData);

      return switch (parseResult) {
        ParseSuccess<List<Comment>>(
          data: final comments,
          warnings: final warnings,
        ) =>
          () {
            if (warnings.isNotEmpty) {
              print('⚠️ Parse warnings: ${warnings.join(', ')}');
            }
            return comments;
          }(),

        ParseError<List<Comment>>(
          message: final message,
          fieldErrors: final errors,
        ) =>
          () {
            print('❌ Parse errors: ${errors.join(', ')}');
            throw FormatException('Failed to parse comments: $message');
          }(),
      };
    });
  }

  static Future<ApiResponse<Author>> getAuthor(int userId) async {
    return _get<Author>('/users/$userId', (jsonData) {
      final parseResult = SafeJSONParser.parseAuthor(jsonData);

      return switch (parseResult) {
        ParseSuccess<Author>(data: final author, warnings: final warnings) =>
          () {
            if (warnings.isNotEmpty) {
              print('⚠️ Author parse warnings: ${warnings.join(', ')}');
            }
            return author;
          }(),

        ParseError<Author>(message: final message) =>
          throw FormatException('Failed to parse author: $message'),
      };
    });
  }

  static Future<ApiResponse<Post>> getPost(int postId) async {
    return _get<Post>('/posts/$postId', (jsonData) {
      final parseResult = SafeJSONParser.parsePost(jsonData);

      return switch (parseResult) {
        ParseSuccess<Post>(data: final post, warnings: final warnings) => () {
          if (warnings.isNotEmpty) {
            print('⚠️ Post parse warnings: ${warnings.join(', ')}');
          }
          return post;
        }(),

        ParseError<Post>(message: final message) =>
          throw FormatException('Failed to parse post: $message'),
      };
    });
  }

  // Enhanced batch parsing with error recovery
  static Future<ApiResponse<List<Author>>> getAuthorsWithErrorRecovery() async {
    return _get<List<Author>>('/users', (jsonData) {
      return switch (jsonData) {
        List<dynamic> authorList => () {
          final List<Author> validAuthors = [];
          final List<String> errors = [];

          for (int i = 0; i < authorList.length; i++) {
            final parseResult = SafeJSONParser.parseAuthor(authorList[i]);

            switch (parseResult) {
              case ParseSuccess<Author>(data: final author):
                validAuthors.add(author);

              case ParseError<Author>(message: final message):
                errors.add('Author $i: $message');
                print('⚠️ Skipping invalid user at index $i: $message');
            }
          }

          if (validAuthors.isEmpty) {
            throw FormatException(
              'No valid authors found. Errors: ${errors.join(', ')}',
            );
          }

          if (errors.isNotEmpty) {
            print(
              '⚠️ Parsed ${validAuthors.length} users with ${errors.length} errors',
            );
          }

          return validAuthors;
        }(),

        _ =>
          throw FormatException(
            'Expected array of users, got ${jsonData.runtimeType}',
          ),
      };
    });
  }
}
