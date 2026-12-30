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
      children: [
        SubpageHeroBanner(
          title: 'About Us',
          breadcrumbs: const ['Home', 'About Us'],
          backgroundImageUrl: ManorRepository.heroImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).pushNamedAndRemoveUntil(
                ManorRoutes.home,
                (_) => false,
              ),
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
              ManorButton(
                label: 'Explore Rooms',
                onPressed: () =>
                    Navigator.of(context).pushNamed(ManorRoutes.rooms),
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

        // Clean, minimalist app-native Social & Legal section (replaces giant web footer)
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.fromLTRB(22, 36, 22, 38),
          child: Column(
            children: [
              const Divider(color: ManorColors.border, height: 1),
              const SizedBox(height: 26),
              Text(
                'CONNECT WITH US',
                style: ManorTypography.eyebrow(color: ManorColors.primary)
                    .copyWith(fontSize: 11.5, letterSpacing: 3.5),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _AboutSocialButton(
                    icon: Icons.facebook_rounded,
                    tooltip: 'Facebook',
                    onTap: () => launchManorUrl(ManorRepository.facebookUrl),
                  ),
                  const SizedBox(width: 14),
                  _AboutSocialButton(
                    icon: Icons.alternate_email_rounded,
                    tooltip: 'X',
                    onTap: () => launchManorUrl(ManorRepository.twitterUrl),
                  ),
                  const SizedBox(width: 14),
                  _AboutSocialButton(
                    icon: Icons.work_outline_rounded,
                    tooltip: 'LinkedIn',
                    onTap: () => launchManorUrl(ManorRepository.linkedInUrl),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LegalTextButton(
                    label: 'Privacy Policy',
                    onTap: () =>
                        Navigator.of(context).pushNamed(ManorRoutes.privacy),
                  ),
                  Container(
                    width: 4,
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: const BoxDecoration(
                      color: ManorColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  _LegalTextButton(
                    label: 'Terms & Conditions',
                    onTap: () =>
                        Navigator.of(context).pushNamed(ManorRoutes.terms),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                '© 2026 Mahogany Manor • Saint John, NB',
                textAlign: TextAlign.center,
                style: ManorTypography.body(
                  fontSize: 12,
                  color: ManorColors.mutedText,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AboutSocialButton extends StatelessWidget {
  const _AboutSocialButton({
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
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: ManorColors.creamBg,
            shape: BoxShape.circle,
            border: Border.all(color: ManorColors.border),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: ManorColors.headingDark, size: 20),
        ),
      ),
    );
  }
}

class _LegalTextButton extends StatelessWidget {
  const _LegalTextButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Text(
          label,
          style: ManorTypography.body(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: ManorColors.headingDark,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
