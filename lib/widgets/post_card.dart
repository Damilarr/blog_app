import 'package:blog_app/models/author.dart';
import 'package:blog_app/models/post.dart';
import 'package:blog_app/providers/author_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostCard extends ConsumerWidget {
  final Post post;
  final int postIndex;
  final VoidCallback onPostTap;
  const PostCard({
    required this.post,
    required this.postIndex,
    super.key,
    required this.onPostTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authorAsyncValue = ref.watch(authorProvider(post.userId));
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.04),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: GestureDetector(
              onTap: onPostTap,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          post.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).badgeTheme.backgroundColor,
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Text(
                            "#$postIndex",
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    post.body,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge,
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
          Divider(height: 10, color: Colors.grey, thickness: 1),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 0, 0),
            child: authorAsyncValue.when(
              data: (author) => _buildAuthor(context, author),
              error:
                  (error, _) => Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.person, color: Colors.black38),
                      ),
                      SizedBox(width: 12),
                      Text("Unknown Author"),
                    ],
                  ),
              loading:
                  () => Row(
                    children: [
                      CircleAvatar(
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text("Loading author.."),
                    ],
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthor(BuildContext context, Author author) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          radius: 16,
          child: Text(
            author.name.isNotEmpty ? author.name[0] : "?",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(author.name, style: Theme.of(context).textTheme.labelMedium),
            Text('@${author.username}'),
          ],
        ),
      ],
    );
  }
}
