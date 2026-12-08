---
name: flutter-motion-design
description: Design Flutter motion that feels smooth and intentional. Use when adding or changing an animation, transition, gesture or micro-interaction, or when the user mentions motion, animate, smooth, fluid, Hero, page transitions, springs, curves or a UI that feels stiff.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

## Decide first
Every animation does one of these jobs. If you cannot name which, leave it out.
- **Feedback**: the app heard that tap.
- **Continuity**: this became that, or came from there.
- **Attention**: look here, once.

## Rules
- Durations and curves come from one `Motion` class. No literals in widgets.

  | Kind | Duration | Curve |
  | --- | --- | --- |
  | Press, toggle | 100-150ms | ease out |
  | Content change, expand | 200-300ms | ease out in, ease in out of view |
  | Full screen | 300-400ms | the platform's own |

- Leaving is faster than arriving. Things the user does often get the shortest
  time, and nothing makes them wait for an animation before they can tap.
- Animate transform and opacity. Animating size, padding or blur lays out or
  repaints on every frame.
- Use the simplest tool: `AnimatedFoo` widgets, then `AnimatedSwitcher`, then
  `TweenAnimationBuilder`, and an `AnimationController` only for sequences or
  gestures. Dispose every controller.
- Whatever follows a finger tracks it 1:1, then settles with a spring started at the
  gesture's velocity. It can be caught again mid-flight.
- Keep the platform's page transitions and back gesture. Use `Hero` for one shared
  element, with a tag from the model id.
- Stagger a list on first load only: 30-50ms apart, six items at most, never while
  scrolling.
- No bounce, overshoot or elastic on everyday controls, whether from a curve or a
  `TweenSequence`. Celebrate rarely.
- Reduced motion swaps movement for a fade, and stops loops. iOS reports
  `reduceMotion` and Android `disableAnimations`, so check both.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- List each animation with its job, duration and reduced-motion behaviour.
- Smoothness is judged in profile mode on a real device. If you did not do that,
  say so rather than calling it smooth.

## Example
```dart
abstract final class Motion {
  static const quick = Duration(milliseconds: 120); // press, toggle
  static const standard = Duration(milliseconds: 250); // content change
  static const enter = Curves.easeOutCubic;
  static const exit = Curves.easeInCubic;

  /// Android and iOS report this through different flags. Check both.
  static bool reduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ||
      View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;
}

/// Content that changes. With reduced motion it only fades.
class SwapIn extends StatelessWidget {
  const SwapIn({super.key, required this.child}); // the child needs a key
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduced = Motion.reduced(context);
    return AnimatedSwitcher(
      duration: Motion.standard,
      reverseDuration: Motion.quick, // leaving is faster than arriving
      switchInCurve: Motion.enter,
      switchOutCurve: Motion.exit,
      transitionBuilder: (child, animation) {
        final fade = FadeTransition(opacity: animation, child: child);
        if (reduced) return fade;
        return SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(0, 0.04), end: Offset.zero),
          ),
          child: fade,
        );
      },
      child: child,
    );
  }
}

/// Press feedback. Listener does not compete with the child's own onTap.
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child});
  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  var _down = false;
  void _set(bool down) => setState(() => _down = down);

  @override
  Widget build(BuildContext context) => Listener(
        onPointerDown: (_) => _set(true),
        onPointerUp: (_) => _set(false),
        onPointerCancel: (_) => _set(false),
        child: AnimatedScale(
          scale: _down && !Motion.reduced(context) ? 0.97 : 1,
          duration: Motion.quick,
          curve: Motion.enter,
          child: widget.child,
        ),
      );
}
```
