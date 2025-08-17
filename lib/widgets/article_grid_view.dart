import 'package:blog_app/models/author.dart';
import 'package:blog_app/utils/responsive_breakpoints.dart';
import 'package:blog_app/widgets/author_card.dart';
import 'package:flutter/material.dart';

class ArticleGridView extends StatelessWidget {
  final List<Author> authors;
  const ArticleGridView({super.key, required this.authors});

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
      itemCount: authors.length,
      itemBuilder: (context, index) {
        return AuthorCard(
          author: authors[index],
          authorIndex: index,
          onAuthorTap:
              () => Navigator.pushNamed(
                context,
                '/author-details',
                arguments: {
                  'authorId': authors[index].id,
                  'authorName': authors[index].name,
                },
              ),
        );
      },
    );
  }
}
