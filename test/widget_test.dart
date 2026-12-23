import 'package:flutter_test/flutter_test.dart';
import 'package:sun_stickers/main.dart';

void main() {
  testWidgets('Catalog renders', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Morning, Sunny'), findsOneWidget);
  });
}
