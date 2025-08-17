// lib/screens/todo_screen.dart
import 'package:blog_app/providers/comment_provider.dart';
import 'package:blog_app/providers/post_providers.dart';
import 'package:blog_app/widgets/comment_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostDetailsScreen extends ConsumerWidget {
  const PostDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String postTitle = '';
    int postId = 0;

    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (arguments != null &&
        arguments['postId'] != null &&
        arguments['postTitle'] != null) {
      postTitle = arguments['postTitle'];
      postId = arguments['postId'];
    }
    final postAsyncValue = ref.watch(postProvider(postId));
    final commentsAsyncValue = ref.watch(commentsProvider(postId));

    return Scaffold(
      appBar: AppBar(title: Text(postTitle)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  postAsyncValue.when(
                    data:
                        (post) => Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.title,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Author ID: ${post.userId}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: Colors.grey[600]),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                post.body,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                    error:
                        (error, stackTrace) => Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.red[300],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Could not load post',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                error.toString(),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: Colors.grey[600]),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                    loading:
                        () => Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).primaryColorLight,
                          ),
                        ),
                  ),
                  // Comments Section
                  commentsAsyncValue.when(
                    data:
                        (comments) => Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Divider(),
                              const SizedBox(height: 16),
                              Text(
                                'Comments (${comments.length})',
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 16),
                              if (comments.isEmpty)
                                Center(
                                  child: Text(
                                    'No comments yet',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Colors.grey[600]),
                                  ),
                                )
                              else
                                ...comments.map(
                                  (comment) => CommentCard(comment: comment),
                                ),
                            ],
                          ),
                        ),
                    error:
                        (error, stackTrace) => Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              const Divider(),
                              const SizedBox(height: 16),
                              Icon(
                                Icons.comment_outlined,
                                size: 48,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Could not load comments',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                    loading:
                        () => const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Divider(),
                              SizedBox(height: 16),
                              Center(
                                child: Column(
                                  children: [
                                    CircularProgressIndicator(strokeWidth: 2),
                                    SizedBox(height: 8),
                                    Text('Loading comments...'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
