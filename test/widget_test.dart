import 'package:flutter_test/flutter_test.dart';
import 'package:manor/main.dart';

void main() {
  testWidgets('ManorApp renders homepage branding and sections', (tester) async {
    await tester.pumpWidget(const ManorApp());
    await tester.pump();

    expect(find.text('Mahogany Manor'), findsWidgets);
    expect(find.text('BOOK YOUR STAY'), findsOneWidget);
    expect(find.text('Our Best Amenities'), findsOneWidget);
    expect(find.text('VIEW ALL REVIEWS'), findsOneWidget);
  });
}
