import 'package:flutter_test/flutter_test.dart';
import 'package:bazinga/main.dart';

void main() {
  testWidgets('Splash screen renders', (tester) async {
    await tester.pumpWidget(const BazingaApp());
    await tester.pump();
    // Splash is the first screen — no errors on startup
    expect(find.byType(BazingaApp), findsOneWidget);
  });
}
