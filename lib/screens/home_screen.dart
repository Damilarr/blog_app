// lib/screens/todo_screen.dart
import 'package:blog_app/providers/post_providers.dart';
import 'package:blog_app/widgets/post_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsValue = ref.watch(postsProvider);
    // Key concept: ref.watch() for reactive updates
    return Scaffold(
      appBar: AppBar(
        title: Text('Article Hub'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              _buildHeaderSection(context),
              postsValue.when(
                data: (posts) => PostGridView(posts: posts),
                error: (error, stackTrace) => Text('could not get posts'),
                loading:
                    () => Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            "Discover Amazing Articles",
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          SizedBox(height: 16),
          Text(
            "Explore insightful content from talented authors across various topics",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
