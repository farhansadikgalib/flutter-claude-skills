---
name: flutter-golden-tests
description: Write Flutter widget and golden tests alongside the feature. Use when adding or changing a widget or screen, or when the user mentions tests, golden tests, widget tests, or test coverage.
allowed-tools: Read, Edit, Grep, Bash
paths: ["lib/**/*.dart", "test/**/*.dart"]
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

## Example
```dart
testWidgets('cart badge shows the item count', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [cartProvider.overrideWith(() => FakeCart([anItem]))],
      child: const MaterialApp(home: Scaffold(body: CartBadge())),
    ),
  );
  await tester.pump(); // not pumpAndSettle: the badge animates forever

  expect(find.text('1'), findsOneWidget);
});
```
