import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skill_examples/flutter_motion_design.dart';
import 'package:skill_examples/flutter_premium_ux.dart';

Widget app(Widget child) =>
    MaterialApp(home: Scaffold(body: Center(child: child)));

void main() {
  Finder slides() => find.descendant(
    of: find.byType(SwapIn),
    matching: find.byType(SlideTransition),
  );

  testWidgets('content slides in normally', (tester) async {
    await tester.pumpWidget(app(const SwapIn(child: Text('a'))));
    expect(slides(), findsOneWidget);
  });

  for (final (name, features) in [
    ('iOS reduceMotion', const FakeAccessibilityFeatures(reduceMotion: true)),
    ('Android disableAnimations', const FakeAccessibilityFeatures(disableAnimations: true)),
  ]) {
    testWidgets('$name removes movement', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue = features;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(app(const SwapIn(child: Text('a'))));
      expect(slides(), findsNothing);
    });
  }

  testWidgets('press scale leaves the tap to its child', (tester) async {
    var taps = 0;
    await tester.pumpWidget(app(PressScale(
      child: TextButton(onPressed: () => taps++, child: const Text('go')),
    )));
    final press = await tester.startGesture(tester.getCenter(find.text('go')));
    await tester.pump();
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 0.97);
    await press.up();
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('favourite flips before the save finishes, once', (tester) async {
    final save = Completer<void>();
    var calls = 0;
    await tester.pumpWidget(app(FavouriteButton(
      initial: false,
      save: (_) {
        calls++;
        return save.future;
      },
    )));
    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    expect(calls, 1);
    save.complete();
  });

  testWidgets('favourite rolls back and offers retry on failure', (tester) async {
    await tester.pumpWidget(app(FavouriteButton(
      initial: false,
      save: (_) async => throw Exception('offline'),
    )));
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
