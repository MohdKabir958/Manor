import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class GalleryView extends StatelessWidget {
  const GalleryView({super.key});

  void _openLightbox(BuildContext context, int initialIndex) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.black.withValues(alpha: 0.94),
        pageBuilder: (context, _, _) => _GalleryLightbox(
          photos: ManorRepository.galleryPhotos,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final photos = ManorRepository.galleryPhotos;

    return ManorShell(
      currentRoute: ManorRoutes.gallery,
      children: [
        SubpageHeroBanner(
          title: 'Gallery',
          breadcrumbs: const ['Home', 'Gallery'],
          backgroundImageUrl: photos.first.url,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).pushNamedAndRemoveUntil(
                ManorRoutes.home,
                (_) => false,
              ),
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.fromLTRB(18, 48, 18, 40),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Memories',
                title: 'Explore Mahogany Manor',
                centered: true,
                titleSize: 34,
              ),
              const SizedBox(height: 28),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: photos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  final photo = photos[index];
                  return GestureDetector(
                    onTap: () => _openLightbox(context, index),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ManorNetworkImage(
                            url: photo.url,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.45),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.zoom_in_rounded,
                                size: 16,
                                color: ManorColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GalleryLightbox extends StatefulWidget {
  const _GalleryLightbox({
    required this.photos,
    required this.initialIndex,
  });

  final List<GalleryPhoto> photos;
  final int initialIndex;

  @override
  State<_GalleryLightbox> createState() => _GalleryLightboxState();
}

class _GalleryLightboxState extends State<_GalleryLightbox> {
  // Large virtual multiplier so both finger swiping and arrow taps loop infinitely
  static const int _loopBase = 1000;
  late final PageController _pageController;
  late int _virtualIndex;

  int get _photoIndex => _virtualIndex % widget.photos.length;

  @override
  void initState() {
    super.initState();
    _virtualIndex = (widget.photos.length * _loopBase) + widget.initialIndex;
    _pageController = PageController(initialPage: _virtualIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _stepPhoto(int delta) {
    _pageController.animateToPage(
      _virtualIndex + delta,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photos[_photoIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          children: [
            // Infinite-loop swipeable viewer
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _virtualIndex = index),
              itemBuilder: (context, index) {
                final item = widget.photos[index % widget.photos.length];
                return InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: ManorNetworkImage(
                        url: item.url,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ),

            // Close button (top-right)
            Positioned(
              top: 10,
              right: 12,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Close',
                icon: const Icon(
                  Icons.close_rounded,
                  color: ManorColors.white,
                  size: 30,
                ),
              ),
            ),

            // Left Previous Arrow (<)
            Positioned(
              left: 10,
              top: 0,
              bottom: 0,
              child: Center(
                child: _LightboxArrowButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Previous photo',
                  onTap: () => _stepPhoto(-1),
                ),
              ),
            ),

            // Right Next Arrow (>)
            Positioned(
              right: 10,
              top: 0,
              bottom: 0,
              child: Center(
                child: _LightboxArrowButton(
                  icon: Icons.chevron_right_rounded,
                  tooltip: 'Next photo',
                  onTap: () => _stepPhoto(1),
                ),
              ),
            ),

            // Caption & counter
            Positioned(
              left: 24,
              right: 24,
              bottom: 24,
              child: Column(
                children: [
                  Text(
                    photo.caption,
                    textAlign: TextAlign.center,
                    style: ManorTypography.heading(
                      fontSize: 22,
                      color: ManorColors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_photoIndex + 1} / ${widget.photos.length}',
                    style: ManorTypography.body(
                      fontSize: 13,
                      color: Colors.white70,
                      height: 1.1,
                    ),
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

class _LightboxArrowButton extends StatelessWidget {
  const _LightboxArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.black.withValues(alpha: 0.48),
        shape: CircleBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.35)),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, color: ManorColors.white, size: 28),
          ),
        ),
      ),
    );
  }
}
