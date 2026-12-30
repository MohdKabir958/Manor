import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();
  final PageController _testimonialController = PageController(viewportFraction: 0.94);
  int _activeReview = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    _testimonialController.dispose();
    super.dispose();
  }

  void _scrollBelowHero() {
    final target = MediaQuery.of(context).size.height.clamp(580.0, 760.0);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  void _stepReview(int delta) {
    final total = ManorRepository.instance.reviews.length;
    if (total == 0) return;
    final next = (_activeReview + delta + total) % total;
    _testimonialController.animateToPage(
      next,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final reviews = ManorRepository.instance.reviews;
    final heroHeight = MediaQuery.of(context).size.height.clamp(600.0, 780.0);
    final latestBlogs = ManorRepository.blogPosts.take(3).toList();

    return ManorShell(
      currentRoute: ManorRoutes.home,
      scrollController: _scrollController,
      children: [
        // 1. Full-Bleed Hero Section
        SizedBox(
          height: heroHeight,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  Colors.black.withValues(alpha: 0.45),
                  BlendMode.darken,
                ),
                child: const ManorNetworkImage(
                  url: ManorRepository.heroImageUrl,
                  fit: BoxFit.cover,
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.25),
                      Colors.black.withValues(alpha: 0.72),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 3),
                      Text(
                        ManorRepository.heroTitle,
                        textAlign: TextAlign.center,
                        style: ManorTypography.heroScript(fontSize: 48),
                      ),
                      const SizedBox(height: 18),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Text(
                          ManorRepository.heroSubtitle,
                          textAlign: TextAlign.center,
                          style: ManorTypography.body(
                            fontSize: 15.5,
                            color: Colors.white.withValues(alpha: 0.92),
                            height: 1.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      ManorButton(
                        label: 'Book Your Stay',
                        isPill: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 34,
                          vertical: 16,
                        ),
                        onPressed: () =>
                            Navigator.of(context).pushNamed(ManorRoutes.contact),
                      ),
                      const Spacer(flex: 2),
                      GestureDetector(
                        onTap: _scrollBelowHero,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.white70,
                              size: 24,
                            ),
                            Text(
                              'Scroll Down',
                              style: ManorTypography.body(
                                fontSize: 12.5,
                                color: Colors.white70,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // 2. About Us Section (#FFFFFF)
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ManorNetworkImage(
                url: ManorRepository.aboutLaptopImageUrl,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              const SectionHeading(
                title: 'About Us\nMahogany Manor',
                titleSize: 38,
              ),
              const SizedBox(height: 18),
              Text(
                ManorRepository.aboutSummary,
                style: ManorTypography.body(fontSize: 15.5, height: 1.8),
              ),
              const SizedBox(height: 12),
              Text(
                ManorRepository.aboutExtended,
                style: ManorTypography.body(fontSize: 15, height: 1.75),
              ),
              const SizedBox(height: 26),
              ManorButton(
                label: 'Read More',
                onPressed: () => Navigator.of(context).pushNamed(ManorRoutes.about),
              ),
            ],
          ),
        ),

        // 3. Testimonials Section (#FFFFFF)
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 64),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Testimonials',
                title: 'What They’re Say\nAbout Us?',
                centered: true,
                titleSize: 36,
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 390,
                child: PageView.builder(
                  controller: _testimonialController,
                  itemCount: reviews.length,
                  onPageChanged: (index) => setState(() => _activeReview = index),
                  itemBuilder: (context, index) => Center(
                    child: ManorTestimonialCard(review: reviews[index]),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ArrowCircleButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: () => _stepReview(-1),
                  ),
                  const SizedBox(width: 14),
                  for (int i = 0; i < reviews.length; i++)
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _activeReview == i ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _activeReview == i
                            ? ManorColors.primary
                            : ManorColors.border,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  const SizedBox(width: 14),
                  _ArrowCircleButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: () => _stepReview(1),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              ManorButton(
                label: 'View All Reviews',
                onPressed: () =>
                    Navigator.of(context).pushNamed(ManorRoutes.reviews),
              ),
            ],
          ),
        ),

        // 4. Our Best Amenities Section (#252638)
        Container(
          color: ManorColors.darkBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 68),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Discover',
                title: 'Our Best Amenities',
                centered: true,
                onDark: true,
                titleSize: 36,
              ),
              const SizedBox(height: 32),
              for (int i = 0; i < ManorRepository.featuredAmenities.length; i++) ...[
                _AmenityDarkCard(amenity: ManorRepository.featuredAmenities[i]),
                if (i < ManorRepository.featuredAmenities.length - 1)
                  const SizedBox(height: 20),
              ],
            ],
          ),
        ),

        // 5. Full-Bleed CTA Banner
        SizedBox(
          height: 360,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ManorNetworkImage(
                url: ManorRepository.ctaBannerImageUrl,
                fit: BoxFit.cover,
              ),
              Container(color: Colors.black.withValues(alpha: 0.48)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Your Perfect Vacation Experience',
                      textAlign: TextAlign.center,
                      style: ManorTypography.heading(
                        fontSize: 36,
                        color: ManorColors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Activities and accommodations',
                      textAlign: TextAlign.center,
                      style: ManorTypography.body(
                        fontSize: 16,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: 28),
                    ManorButton(
                      label: 'Book Now',
                      onPressed: () =>
                          Navigator.of(context).pushNamed(ManorRoutes.contact),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // 6. Our Blogs Section (#FAF5F2)
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 68),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Our Blogs',
                title: 'Get More Update For\nMahogany Manor',
                centered: true,
                titleSize: 34,
              ),
              const SizedBox(height: 32),
              for (final post in latestBlogs) ...[
                _HomeBlogCard(
                  post: post,
                  onTap: () => Navigator.of(context).pushNamed(
                    ManorRoutes.blogDetail,
                    arguments: post,
                  ),
                ),
                const SizedBox(height: 28),
              ],
              const SizedBox(height: 6),
              ManorButton(
                label: 'View All Blogs',
                onPressed: () => Navigator.of(context).pushNamed(ManorRoutes.blog),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArrowCircleButton extends StatelessWidget {
  const _ArrowCircleButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: ManorColors.white,
          shape: BoxShape.circle,
          border: Border.all(color: ManorColors.border),
          boxShadow: ManorShadows.reviewCard,
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: ManorColors.headingDark, size: 22),
      ),
    );
  }
}

class _AmenityDarkCard extends StatelessWidget {
  const _AmenityDarkCard({required this.amenity});

  final ManorAmenity amenity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      color: ManorColors.darkCard,
      child: Column(
        children: [
          if (amenity.imageUrl != null)
            SizedBox(
              width: 56,
              height: 56,
              child: ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  ManorColors.white,
                  BlendMode.srcIn,
                ),
                child: ManorNetworkImage(
                  url: amenity.imageUrl!,
                  fit: BoxFit.contain,
                  fallbackIcon: Icons.spa_outlined,
                ),
              ),
            )
          else
            const Icon(Icons.spa_outlined, color: ManorColors.white, size: 48),
          const SizedBox(height: 18),
          Text(
            amenity.title.toUpperCase(),
            textAlign: TextAlign.center,
            style: ManorTypography.heading(
              fontSize: 22,
              color: ManorColors.white,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            amenity.description,
            textAlign: TextAlign.center,
            style: ManorTypography.body(
              fontSize: 14.5,
              color: ManorColors.footerMuted,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeBlogCard extends StatelessWidget {
  const _HomeBlogCard({
    required this.post,
    required this.onTap,
  });

  final ManorBlogPost post;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRect(
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: ManorNetworkImage(
                url: post.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -34),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
              decoration: const BoxDecoration(
                color: ManorColors.white,
                boxShadow: ManorShadows.softCard,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  const SizedBox(height: 12),
                  Text(
                    post.title,
                    style: ManorTypography.heading(
                      fontSize: 24,
                      color: ManorColors.headingDark,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ManorColors.border),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: ManorColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
