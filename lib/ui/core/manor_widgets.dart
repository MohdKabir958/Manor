import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../domain/models/manor_models.dart';
import 'manor_theme.dart';

Future<void> launchManorUrl(String rawUrl) async {
  final uri = Uri.tryParse(rawUrl);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Primary Manor button matching `.btn-1` (sharp rectangular) or hero pill (`isPill: true`).
class ManorButton extends StatelessWidget {
  const ManorButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isPill = false,
    this.isOutlined = false,
    this.fullWidth = false,
    this.backgroundColor = ManorColors.primary,
    this.borderRadius,
    this.padding = const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isPill;
  final bool isOutlined;
  final bool fullWidth;
  final Color backgroundColor;
  final double? borderRadius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? (isPill ? 50.0 : 0.0);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: isOutlined
          ? const BorderSide(color: ManorColors.whiteSubtle)
          : BorderSide.none,
    );

    final child = Text(
      label.toUpperCase(),
      style: ManorTypography.button(
        color: ManorColors.white,
        fontSize: isPill ? 13.5 : 13,
        fontWeight: isPill ? FontWeight.w700 : FontWeight.w500,
      ),
    );

    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isOutlined ? Colors.transparent : backgroundColor,
        foregroundColor: ManorColors.white,
        disabledBackgroundColor: ManorColors.primary.withValues(alpha: 0.6),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: padding,
        shape: shape,
      ),
      child: child,
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}

/// Eyebrow + Cormorant heading matching `.section_heading_title_small` + `h2`.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    this.eyebrow,
    required this.title,
    this.centered = false,
    this.onDark = false,
    this.titleSize = 36,
  });

  final String? eyebrow;
  final String title;
  final bool centered;
  final bool onDark;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final align = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        if (eyebrow != null) ...[
          Text(
            eyebrow!.toUpperCase(),
            textAlign: textAlign,
            style: ManorTypography.eyebrow(color: ManorColors.primary),
          ),
          const SizedBox(height: 10),
        ],
        Text(
          title,
          textAlign: textAlign,
          style: ManorTypography.heading(
            fontSize: titleSize,
            color: onDark ? ManorColors.white : ManorColors.headingDark,
          ),
        ),
      ],
    );
  }
}

/// Resilient network image with warm cream placeholder while loading.
class ManorNetworkImage extends StatelessWidget {
  const ManorNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.color,
    this.colorBlendMode,
    this.fallbackIcon = Icons.home_outlined,
  });

  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Color? color;
  final BlendMode? colorBlendMode;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      color: color,
      colorBlendMode: colorBlendMode,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          width: width,
          height: height,
          color: ManorColors.creamBg,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: ManorColors.primary,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: ManorColors.creamBg,
          alignment: Alignment.center,
          child: Icon(
            fallbackIcon,
            size: 38,
            color: ManorColors.primary.withValues(alpha: 0.7),
          ),
        );
      },
    );
  }
}

/// Subpage hero banner matching `.page-title` + glassmorphic pill `.mmanor-breadcrumb`.
class SubpageHeroBanner extends StatelessWidget {
  const SubpageHeroBanner({
    super.key,
    required this.title,
    required this.breadcrumbs,
    required this.backgroundImageUrl,
    this.height = 290,
    this.onBreadcrumbTap,
  });

  final String title;
  final List<String> breadcrumbs;
  final String backgroundImageUrl;
  final double height;
  final ValueChanged<int>? onBreadcrumbTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.35),
              BlendMode.darken,
            ),
            child: ManorNetworkImage(
              url: backgroundImageUrl,
              fit: BoxFit.cover,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.70),
                  Colors.black.withValues(alpha: 0.40),
                  Colors.black.withValues(alpha: 0.55),
                ],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 62, 20, 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title.toUpperCase(),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: ManorTypography.heading(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: ManorColors.white,
                      letterSpacing: 1.5,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: ManorColors.whiteGlass,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: ManorColors.whiteSubtle),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        for (int i = 0; i < breadcrumbs.length; i++) ...[
                          if (i > 0)
                            const Icon(
                              Icons.chevron_right,
                              size: 14,
                              color: Colors.white70,
                            ),
                          GestureDetector(
                            onTap: onBreadcrumbTap != null && i < breadcrumbs.length - 1
                                ? () => onBreadcrumbTap!(i)
                                : null,
                            child: Text(
                              breadcrumbs[i],
                              style: ManorTypography.body(
                                fontSize: 12.5,
                                fontWeight: i == breadcrumbs.length - 1
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: i == breadcrumbs.length - 1
                                    ? ManorColors.white
                                    : Colors.white70,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ],
                      ],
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

/// Exact `.testimonial-1-block` quote card with circular `#C77A63` quote badge.
class ManorTestimonialCard extends StatelessWidget {
  const ManorTestimonialCard({
    super.key,
    required this.review,
  });

  final ManorReview review;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
      decoration: const BoxDecoration(
        color: ManorColors.white,
        boxShadow: ManorShadows.softCard,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Expanded(
                child: Divider(color: ManorColors.border, thickness: 1),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: ManorColors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.format_quote_rounded,
                  color: ManorColors.white,
                  size: 24,
                ),
              ),
              const Expanded(
                child: Divider(color: ManorColors.border, thickness: 1),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            review.content,
            textAlign: TextAlign.center,
            maxLines: 6,
            overflow: TextOverflow.ellipsis,
            style: ManorTypography.body(
              fontSize: 15,
              color: ManorColors.bodyText,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              review.rating,
              (_) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.5),
                child: Icon(Icons.star_rounded, color: ManorColors.starGold, size: 18),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            review.author,
            style: ManorTypography.heading(
              fontSize: 26,
              color: ManorColors.headingDark,
            ),
          ),
        ],
      ),
    );
  }
}

/// Diagonal polygon overlay matching the website's room/category card clip-path.
class SlantedTopClipper extends CustomClipper<Path> {
  const SlantedTopClipper({this.slant = 28});

  final double slant;

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, slant)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant SlantedTopClipper oldClipper) {
    return oldClipper.slant != slant;
  }
}
