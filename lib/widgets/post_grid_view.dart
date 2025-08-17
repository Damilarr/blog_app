import 'package:blog_app/models/post.dart';
import 'package:blog_app/utils/responsive_breakpoints.dart';
import 'package:blog_app/widgets/post_card.dart';
import 'package:flutter/material.dart';

class PostGridView extends StatelessWidget {
  final List<Post> posts;
  const PostGridView({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 400,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: ResponsiveBreakpoints.isMobile(context) ? 1.5 : 1,
      ),
      shrinkWrap: true,
      itemCount: posts.length,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return PostCard(
          post: posts[index],
          postIndex: index,
          onPostTap:
              () => Navigator.pushNamed(
                context,
                '/post-details',
                arguments: {'postId': index, 'postTitle': posts[index].title},
              ),
        );
      },
    );
  }
}
