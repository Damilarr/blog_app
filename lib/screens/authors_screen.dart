import 'package:blog_app/providers/author_providers.dart';
import 'package:blog_app/widgets/article_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthorsScreen extends ConsumerWidget {
  const AuthorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authorsAsyncValue = ref.watch(authorsProvider);
    return authorsAsyncValue.when(
      data: (authors) => ArticleGridView(authors: authors),
      error: (error, stackTrace) => Text('could not get authors'),
      loading:
          () => Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Theme.of(context).primaryColorLight,
            ),
          ),
    );
  }
}
