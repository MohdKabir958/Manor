import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../home/views/home_view.dart';

/// Animated launch screen that reveals the "Mahogany Manor" header script
/// left-to-right like handwriting with a terracotta underline sweep, then
/// smoothly fades into the home screen.
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _revealAnimation;
  late final Animation<double> _fadeInAnimation;
  late final Animation<double> _lineSweepAnimation;
  late final Animation<double> _subtitleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _fadeInAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
    );

    _revealAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.72, curve: Curves.easeInOutCubic),
    );

    _lineSweepAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.50, 0.85, curve: Curves.easeOutCubic),
    );

    _subtitleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.65, 0.96, curve: Curves.easeOut),
    );

    _controller.forward().then((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          settings: const RouteSettings(name: ManorRoutes.home),
          transitionDuration: const Duration(milliseconds: 520),
          pageBuilder: (_, _, _) => const HomeView(),
          transitionsBuilder: (_, animation, _, child) => FadeTransition(
            opacity: animation,
            child: child,
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManorColors.darkBg,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Left-to-right handwriting reveal of exact header Corinthia script
                  FadeTransition(
                    opacity: _fadeInAnimation,
                    child: ClipRect(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        widthFactor: _revealAnimation.value.clamp(0.001, 1.0),
                        child: Text(
                          ManorRepository.brandName,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          softWrap: false,
                          style: ManorTypography.logo(
                            fontSize: 54,
                            color: ManorColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Subtle terracotta underline sweep
                  SizedBox(
                    width: 190,
                    height: 2.2,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: _lineSweepAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: ManorColors.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Location eyebrow fading in smoothly
                  Opacity(
                    opacity: _subtitleAnimation.value,
                    child: Transform.translate(
                      offset: Offset(0, 8 * (1 - _subtitleAnimation.value)),
                      child: Text(
                        'SAINT JOHN • EST. 1905',
                        style: ManorTypography.eyebrow(
                          color: ManorColors.footerMuted,
                        ).copyWith(fontSize: 11.5, letterSpacing: 3.5),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
