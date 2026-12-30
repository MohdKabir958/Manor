import 'package:flutter_test/flutter_test.dart';
import 'package:manor/main.dart';

void main() {
  testWidgets('ManorApp renders bottom nav bar without Blog section', (
    tester,
  ) async {
    await tester.pumpWidget(const ManorApp(showSplash: false));
    await tester.pump();

    expect(find.text('Mahogany Manor'), findsWidgets);
    expect(find.text('BOOK YOUR STAY'), findsOneWidget);
    expect(find.text('Our Best Amenities'), findsOneWidget);
    expect(find.text('VIEW ALL REVIEWS'), findsOneWidget);

    // 5-tab bottom navigation bar
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Rooms'), findsWidgets);
    expect(find.text('Gallery'), findsWidgets);
    expect(find.text('Contact'), findsOneWidget);

    // Blog section removed from app
    expect(find.text('Blog'), findsNothing);
    expect(find.text('VIEW ALL BLOGS'), findsNothing);
  });

  testWidgets('SplashView renders Mahogany Manor animated screen', (
    tester,
  ) async {
    await tester.pumpWidget(const ManorApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Mahogany Manor'), findsOneWidget);
    expect(find.text('SAINT JOHN • EST. 1905'), findsOneWidget);
  });
}
