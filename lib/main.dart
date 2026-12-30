import 'package:material_ui/material_ui.dart';

import 'data/repositories/manor_repository.dart';
import 'domain/models/manor_models.dart';
import 'ui/core/manor_shell.dart';
import 'ui/core/manor_theme.dart';
import 'ui/features/about/views/about_view.dart';
import 'ui/features/contact/views/contact_view.dart';
import 'ui/features/gallery/views/gallery_view.dart';
import 'ui/features/home/views/home_view.dart';
import 'ui/features/legal/views/legal_view.dart';
import 'ui/features/reviews/views/reviews_view.dart';
import 'ui/features/rooms/views/category_rooms_view.dart';
import 'ui/features/rooms/views/room_detail_view.dart';
import 'ui/features/rooms/views/rooms_view.dart';
import 'ui/features/splash/views/splash_view.dart';

void main() {
  runApp(const ManorApp());
}

class ManorApp extends StatelessWidget {
  const ManorApp({super.key, this.showSplash = true});

  final bool showSplash;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ManorRepository.brandName,
      debugShowCheckedModeBanner: false,
      theme: ManorTheme.lightTheme,
      initialRoute: showSplash ? ManorRoutes.splash : ManorRoutes.home,
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ManorRoutes.splash:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashView(),
        );
      case ManorRoutes.home:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (_, _, _) => const HomeView(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case ManorRoutes.about:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (_, _, _) => const AboutView(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case ManorRoutes.rooms:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (_, _, _) => const RoomsView(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case ManorRoutes.categoryRooms:
        final category = settings.arguments as RoomCategory? ??
            ManorRepository.categories.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CategoryRoomsView(category: category),
        );
      case ManorRoutes.roomDetail:
        final room =
            settings.arguments as ManorRoom? ?? ManorRepository.rooms.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => RoomDetailView(room: room),
        );
      case ManorRoutes.gallery:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (_, _, _) => const GalleryView(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case ManorRoutes.reviews:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ReviewsView(),
        );
      case ManorRoutes.contact:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (_, _, _) => const ContactView(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case ManorRoutes.privacy:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LegalView(
            title: 'Privacy Policy',
            route: ManorRoutes.privacy,
          ),
        );
      case ManorRoutes.terms:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LegalView(
            title: 'Terms & Conditions',
            route: ManorRoutes.terms,
          ),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomeView(),
        );
    }
  }
}
