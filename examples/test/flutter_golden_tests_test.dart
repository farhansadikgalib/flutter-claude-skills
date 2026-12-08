import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skill_examples/flutter_widget_perf.dart';

// #region skill
Widget badgeWith(int count) => ProviderScope(
      overrides: [cartCountProvider.overrideWithValue(count)],
      child: const MaterialApp(home: Scaffold(body: CartBadge())),
    );

void main() {
  testWidgets('cart badge shows the item count', (tester) async {
    await tester.pumpWidget(badgeWith(1));

    expect(find.text('1'), findsOneWidget);
  });

  // Tagged, because pixels differ between macOS and Linux:
  // run goldens on one OS with `flutter test --tags golden`.
  testWidgets('cart badge looks right on a phone', (tester) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(badgeWith(12));

    await expectLater(
      find.byType(CartBadge),
      matchesGoldenFile('goldens/cart_badge_phone.png'),
    );
  }, tags: 'golden');
}
// #endregion
