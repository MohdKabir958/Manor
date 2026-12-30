import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class BlogView extends StatelessWidget {
  const BlogView({super.key});

  @override
  Widget build(BuildContext context) {
    const posts = ManorRepository.blogPosts;

    return ManorShell(
      currentRoute: ManorRoutes.blog,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: 'Blog',
          breadcrumbs: const ['Home', 'Blog'],
          backgroundImageUrl: posts.first.imageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 52),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Our Blogs',
                title: 'Stories & Travel Guides',
                centered: true,
                titleSize: 34,
              ),
              const SizedBox(height: 30),
              for (final post in posts) ...[
                _BlogListCard(
                  post: post,
                  onTap: () => Navigator.of(context).pushNamed(
                    ManorRoutes.blogDetail,
                    arguments: post,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _BlogListCard extends StatelessWidget {
  const _BlogListCard({
    required this.post,
    required this.onTap,
  });

  final ManorBlogPost post;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          color: ManorColors.white,
          boxShadow: ManorShadows.softCard,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: ManorNetworkImage(
                url: post.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    color: ManorColors.primaryTint,
                    child: Text(
                      post.dateLabel.toUpperCase(),
                      style: ManorTypography.body(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: ManorColors.primary,
                        height: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    post.title,
                    style: ManorTypography.heading(
                      fontSize: 25,
                      color: ManorColors.headingDark,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    post.excerpt,
                    style: ManorTypography.body(fontSize: 14.5, height: 1.65),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        'READ ARTICLE',
                        style: ManorTypography.button(
                          fontSize: 12.5,
                          color: ManorColors.primary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: ManorColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
