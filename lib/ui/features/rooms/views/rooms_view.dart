import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class RoomsView extends StatelessWidget {
  const RoomsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ManorShell(
      currentRoute: ManorRoutes.rooms,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: 'Rooms',
          breadcrumbs: const ['Home', 'Rooms'],
          backgroundImageUrl: ManorRepository.ctaBannerImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 54),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Choose Your Stay',
                title: 'Our Beautiful Rooms',
                centered: true,
                titleSize: 36,
              ),
              const SizedBox(height: 32),
              for (final category in ManorRepository.categories) ...[
                _RoomCategoryCard(
                  category: category,
                  onTap: () => Navigator.of(context).pushNamed(
                    ManorRoutes.categoryRooms,
                    arguments: category,
                  ),
                ),
                const SizedBox(height: 28),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _RoomCategoryCard extends StatelessWidget {
  const _RoomCategoryCard({
    required this.category,
    required this.onTap,
  });

  final RoomCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          color: ManorColors.white,
          boxShadow: ManorShadows.roomCard,
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 11,
                  child: ManorNetworkImage(
                    url: category.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 150),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipPath(
                clipper: const SlantedTopClipper(slant: 28),
                child: Container(
                  color: ManorColors.white,
                  padding: const EdgeInsets.fromLTRB(22, 40, 22, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'From \$${category.startingPrice} / Night',
                        style: ManorTypography.body(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: ManorColors.primary,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        category.name,
                        style: ManorTypography.heading(
                          fontSize: 28,
                          color: ManorColors.headingDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: ManorTypography.body(
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Text(
                            'VIEW ROOMS',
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
