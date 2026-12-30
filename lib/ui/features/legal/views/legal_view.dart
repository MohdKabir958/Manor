import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class LegalView extends StatelessWidget {
  const LegalView({
    super.key,
    required this.title,
    required this.route,
  });

  final String title;
  final String route;

  @override
  Widget build(BuildContext context) {
    return ManorShell(
      currentRoute: route,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: title,
          breadcrumbs: ['Home', title],
          backgroundImageUrl: ManorRepository.heroImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 90),
          alignment: Alignment.center,
          child: Text(
            'Coming Soon.....',
            textAlign: TextAlign.center,
            style: ManorTypography.heading(
              fontSize: 36,
              color: ManorColors.headingDark,
            ),
          ),
        ),
      ],
    );
  }
}
