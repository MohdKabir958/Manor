import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class BlogDetailView extends StatelessWidget {
  const BlogDetailView({
    super.key,
    required this.post,
  });

  final ManorBlogPost post;

  @override
  Widget build(BuildContext context) {
    final suggested = ManorRepository.blogPosts
        .where((item) => item.slug != post.slug)
        .take(3)
        .toList();

    return ManorShell(
      currentRoute: ManorRoutes.blog,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: post.dateLabel,
          breadcrumbs: ['Home', 'Blog', post.dateLabel],
          backgroundImageUrl: post.imageUrl,
          onBreadcrumbTap: (index) {
            if (index == 0) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            } else if (index == 1) {
              Navigator.of(context).maybePop();
            }
          },
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 38),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: ManorNetworkImage(
                    url: post.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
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
              const SizedBox(height: 14),
              Text(
                post.title,
                style: ManorTypography.heading(
                  fontSize: 32,
                  color: ManorColors.headingDark,
                  height: 1.18,
                ),
              ),
              const SizedBox(height: 18),
              for (final paragraph in post.paragraphs) ...[
                Text(
                  paragraph,
                  style: ManorTypography.body(fontSize: 15.5, height: 1.8),
                ),
                const SizedBox(height: 14),
              ],
              const SizedBox(height: 22),
              const Divider(color: ManorColors.border),
              const SizedBox(height: 26),
              Text(
                'Suggested Blogs',
                style: ManorTypography.heading(fontSize: 28),
              ),
              const SizedBox(height: 16),
              for (final item in suggested)
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacementNamed(
                    ManorRoutes.blogDetail,
                    arguments: item,
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: ManorColors.creamBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: ManorNetworkImage(
                            url: item.imageUrl,
                            width: 78,
                            height: 62,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: ManorTypography.heading(
                              fontSize: 19,
                              color: ManorColors.headingDark,
                              height: 1.2,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ManorColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
