import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class CategoryRoomsView extends StatelessWidget {
  const CategoryRoomsView({
    super.key,
    required this.category,
  });

  final RoomCategory category;

  @override
  Widget build(BuildContext context) {
    final rooms = ManorRepository.instance.roomsByCategory(category.slug);

    return ManorShell(
      currentRoute: ManorRoutes.rooms,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: category.name,
          breadcrumbs: ['Home', 'Rooms', category.name],
          backgroundImageUrl: category.imageUrl,
          onBreadcrumbTap: (index) {
            if (index == 0) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            } else if (index == 1) {
              Navigator.of(context).maybePop();
            }
          },
        ),
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 48),
          child: Column(
            children: [
              SectionHeading(
                eyebrow: 'Accommodation',
                title: category.name,
                centered: true,
                titleSize: 36,
              ),
              const SizedBox(height: 10),
              Text(
                category.description,
                textAlign: TextAlign.center,
                style: ManorTypography.body(fontSize: 15, height: 1.65),
              ),
              const SizedBox(height: 30),
              for (final room in rooms) ...[
                _RoomListCard(
                  room: room,
                  onTap: () => Navigator.of(context).pushNamed(
                    ManorRoutes.roomDetail,
                    arguments: room,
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

class _RoomListCard extends StatelessWidget {
  const _RoomListCard({
    required this.room,
    required this.onTap,
  });

  final ManorRoom room;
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
                  aspectRatio: 16 / 10,
                  child: ManorNetworkImage(
                    url: room.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 146),
              ],
            ),
            // Slanted white card overlay
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipPath(
                clipper: const SlantedTopClipper(slant: 24),
                child: Container(
                  color: ManorColors.white,
                  padding: const EdgeInsets.fromLTRB(22, 36, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        room.name,
                        style: ManorTypography.heading(
                          fontSize: 28,
                          color: ManorColors.headingDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        room.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: ManorTypography.body(fontSize: 14, height: 1.55),
                      ),
                      const SizedBox(height: 14),
                      ManorButton(
                        label: 'View Room & Book',
                        borderRadius: 6,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        onPressed: onTap,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Circular #C77A63 Price Badge
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: ManorColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: ManorShadows.reviewCard,
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Price',
                      style: ManorTypography.body(
                        fontSize: 10.5,
                        color: Colors.white70,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '\$${room.pricePerNight}',
                      style: ManorTypography.heading(
                        fontSize: 22,
                        color: ManorColors.white,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
