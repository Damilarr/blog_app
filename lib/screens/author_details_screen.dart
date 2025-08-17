import 'package:blog_app/models/post.dart';
import 'package:blog_app/providers/author_providers.dart';
import 'package:blog_app/providers/post_providers.dart';
import 'package:blog_app/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthorDetailsScreen extends ConsumerWidget {
  const AuthorDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int authorId = 0;
    String authorName = '';

    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (arguments != null && arguments['authorId'] != null) {
      authorId = arguments['authorId'];
      authorName = arguments['authorName'] ?? '';
    }

    final authorAsyncValue = ref.watch(authorProvider(authorId));
    final postsAsyncValue = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(authorName.isNotEmpty ? authorName : 'Author Details'),
        elevation: 0,
      ),
      body: authorAsyncValue.when(
        data: (author) => _buildAuthorDetails(context, author, postsAsyncValue),
        error: (error, stackTrace) => _buildErrorState(context, error),
        loading: () => _buildLoadingState(context),
      ),
    );
  }

  Widget _buildAuthorDetails(BuildContext context, author, postsAsyncValue) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Author header section
          _buildAuthorHeader(context, author),

          // Author posts section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'Posts by ${author.name}',
                  style: GoogleFonts.exo(
                    textStyle: Theme.of(context).textTheme.titleLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // Posts list
          _buildPostsList(context, author, postsAsyncValue),
        ],
      ),
    );
  }

  Widget _buildPostsList(
    BuildContext context,
    author,
    AsyncValue<List<Post>> postsAsyncValue,
  ) {
    return postsAsyncValue.when(
      data: (posts) {
        final authorPosts =
            posts.where((post) => post.userId == author.id).toList();

        if (authorPosts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Icon(
                    Icons.article_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No posts yet',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This author hasn\'t published any posts yet.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          itemCount: authorPosts.length,
          itemBuilder: (context, index) {
            final post = authorPosts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: PostCard(
                post: post,
                postIndex: index,
                onPostTap: () {
                  Navigator.pushNamed(
                    context,
                    '/post-details',
                    arguments: {'postId': post.id, 'postTitle': post.title},
                  );
                },
              ),
            );
          },
        );
      },
      error:
          (error, stackTrace) => Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Icon(Icons.error_outline, size: 48, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Could not load posts',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
      loading:
          () => Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading posts...',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _buildAuthorHeader(BuildContext context, author) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Profile picture and basic info
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: theme.colorScheme.primary,
                child: Text(
                  _getInitials(author.name),
                  style: GoogleFonts.exo(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author.name,
                      style: GoogleFonts.exo(
                        textStyle: theme.textTheme.headlineSmall,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '@${author.username}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Contact information cards
          _buildInfoSection(context, author),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, author) {
    return Column(
      children: [
        // Email
        _buildInfoCard(
          context,
          icon: Icons.email_outlined,
          title: 'Email',
          content: author.email,
        ),

        const SizedBox(height: 12),

        // Phone
        _buildInfoCard(
          context,
          icon: Icons.phone_outlined,
          title: 'Phone',
          content: author.phone,
        ),

        const SizedBox(height: 12),

        // Website
        if (author.website.isNotEmpty)
          _buildInfoCard(
            context,
            icon: Icons.language_outlined,
            title: 'Website',
            content: author.website,
          ),

        if (author.website.isNotEmpty) const SizedBox(height: 12),

        // Address
        if (author.address['city'] != null)
          _buildInfoCard(
            context,
            icon: Icons.location_on_outlined,
            title: 'Location',
            content:
                '${author.address['city']}, ${author.address['zipcode'] ?? ''}',
          ),

        if (author.address['city'] != null) const SizedBox(height: 12),

        // Company
        if (author.company != null && author.company!['name'] != null)
          _buildInfoCard(
            context,
            icon: Icons.business_outlined,
            title: 'Company',
            content: author.company!['name'].toString(),
            subtitle: author.company!['catchPhrase']?.toString(),
          ),
      ],
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    String? subtitle,
  }) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  content,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            strokeWidth: 2,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Loading author details...',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const SizedBox(height: 16),
            Text(
              'Could not load author',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty) {
      return nameParts[0].substring(0, 2).toUpperCase();
    }
    return 'AU';
  }
}
