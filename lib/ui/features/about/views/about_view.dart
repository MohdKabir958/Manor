import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = ManorRepository.instance.reviews;

    return ManorShell(
      currentRoute: ManorRoutes.about,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: 'About Us',
          breadcrumbs: const ['Home', 'About Us'],
          backgroundImageUrl: ManorRepository.heroImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ManorNetworkImage(
                url: ManorRepository.aboutLaptopImageUrl,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 28),
              const SectionHeading(
                eyebrow: 'Welcome',
                title: 'Mahogany Manor',
                titleSize: 38,
              ),
              const SizedBox(height: 16),
              Text(
                ManorRepository.aboutSummary,
                style: ManorTypography.body(fontSize: 15.5, height: 1.8),
              ),
              const SizedBox(height: 14),
              Text(
                ManorRepository.aboutExtended,
                style: ManorTypography.body(fontSize: 15.5, height: 1.8),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ManorButton(
                    label: 'Explore Rooms',
                    onPressed: () =>
                        Navigator.of(context).pushNamed(ManorRoutes.rooms),
                  ),
                  OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).pushNamed(ManorRoutes.blog),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ManorColors.primary,
                      side: const BorderSide(color: ManorColors.primary),
                      shape: const RoundedRectangleBorder(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 15,
                      ),
                    ),
                    child: Text(
                      'READ OUR BLOG',
                      style: ManorTypography.button(color: ManorColors.primary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 52),
          child: Column(
            children: [
              const SectionHeading(
                eyebrow: 'Testimonials',
                title: 'What Our Guests Say',
                centered: true,
                titleSize: 34,
              ),
              const SizedBox(height: 16),
              for (final review in reviews) ManorTestimonialCard(review: review),
              const SizedBox(height: 14),
              ManorButton(
                label: 'View All Reviews',
                onPressed: () =>
                    Navigator.of(context).pushNamed(ManorRoutes.reviews),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
