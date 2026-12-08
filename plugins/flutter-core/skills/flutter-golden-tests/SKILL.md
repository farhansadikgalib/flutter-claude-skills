---
name: flutter-golden-tests
description: Write Flutter widget and golden tests alongside the feature. Use when adding or changing a widget or screen, or when the user mentions tests, golden tests, widget tests, or test coverage.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Every new widget ships with a widget test in the same change, not a follow-up.
- Anything with layout rules gets a golden test, one per breakpoint you support.
- State is faked at the boundary, never hit over the network: `ProviderScope`
  overrides for Riverpod, `blocTest` or a mock cubit for Bloc, a fake controller
  for GetX.
- Never call `pumpAndSettle()` on a screen with an indefinite animation. Use
  `pump(Duration(...))`.
- Test names read as behaviour, not as method names.

## Verify before finishing
- Run `flutter test` and report the pass and fail counts.
- If a golden changed, look at the image before running `--update-goldens`, and
  say what moved.

## Example
```dart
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
```
