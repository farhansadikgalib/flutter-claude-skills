import 'package:material_ui/material_ui.dart';

// #region skill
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
// #endregion
