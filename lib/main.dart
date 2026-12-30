import 'package:material_ui/material_ui.dart';

import 'data/repositories/manor_repository.dart';
import 'domain/models/manor_models.dart';
import 'ui/core/manor_shell.dart';
import 'ui/core/manor_theme.dart';
import 'ui/features/about/views/about_view.dart';
import 'ui/features/blog/views/blog_detail_view.dart';
import 'ui/features/blog/views/blog_view.dart';
import 'ui/features/contact/views/contact_view.dart';
import 'ui/features/gallery/views/gallery_view.dart';
import 'ui/features/home/views/home_view.dart';
import 'ui/features/legal/views/legal_view.dart';
import 'ui/features/reviews/views/reviews_view.dart';
import 'ui/features/rooms/views/category_rooms_view.dart';
import 'ui/features/rooms/views/room_detail_view.dart';
import 'ui/features/rooms/views/rooms_view.dart';

void main() {
  runApp(const ManorApp());
}

class ManorApp extends StatelessWidget {
  const ManorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ManorRepository.brandName,
      debugShowCheckedModeBanner: false,
      theme: ManorTheme.lightTheme,
      initialRoute: ManorRoutes.home,
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ManorRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomeView(),
        );
      case ManorRoutes.about:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AboutView(),
        );
      case ManorRoutes.rooms:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const RoomsView(),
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
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const GalleryView(),
        );
      case ManorRoutes.blog:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const BlogView(),
        );
      case ManorRoutes.blogDetail:
        final post = settings.arguments as ManorBlogPost? ??
            ManorRepository.blogPosts.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => BlogDetailView(post: post),
        );
      case ManorRoutes.reviews:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ReviewsView(),
        );
      case ManorRoutes.contact:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ContactView(),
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
