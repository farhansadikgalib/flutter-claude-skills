---
name: flutter-premium-ux
description: Make Flutter screens feel polished and premium. Use when building or redesigning a screen, flow or form, or when the user mentions premium, polish, UX, beautiful, modern, delightful, professional, haptics, visual hierarchy, or an app that looks cheap or generic.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *), Bash(dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart" *)
---

Premium means fast, calm and forgiving. It is mostly what you remove.

## Do these in order
1. Before writing code, load the skills this screen needs: `flutter-motion-design` if
   anything moves, `flutter-a11y-audit` if it has controls, `flutter-image-perf` if it
   has pictures.
2. Say in one sentence what the user came to this screen to do.
3. Make the change.
4. Run the verify commands of every skill you loaded. The work is not done until they
   have run, and your summary quotes their output.

## Hierarchy
- One primary action per screen, as the only filled button.
- Spacing from one scale: 4, 8, 12, 16, 24, 32, 48. Related things sit closer
  together than unrelated ones.
- At most three text sizes and two weights per screen, all from the `textTheme`.
- Separate with space first, then a tint, then a line. Shadows only on
  what floats above the page, so never on cards in a list.
- One accent colour, saved for things you can act on.
- Skip the generic look: gradients behind everything, glass panels, every item in
  its own rounded card, an emoji for an icon.

## Motion
- Every animation gives feedback, shows continuity or draws attention once. Cut the
  rest. Decoration is what makes an app feel cheap.
- 100-300ms, ease out. No bounce, overshoot or elastic, including a hand-made
  `TweenSequence` that goes past its end value.
- Stagger six items at most, on first load only, never as rows scroll into view.
- Honour reduced motion on both platforms, loops and shimmer included.

## Response
- Something visible happens within 100ms of every tap.
- Likes, toggles and reorders are optimistic: change now, save behind, roll back
  with a retry. Payments and anything irreversible wait for the server.
- Skeletons for first load. On refresh, the old content stays on screen.
- A slow button shows progress inside itself and keeps its width.
- Haptics confirm what the user did: `selectionClick` for a toggle or picker,
  `mediumImpact` for a drop. Never for scrolling or things that happened by
  themselves.

## Forgiveness
- Undo beats "Are you sure?". Confirm only what cannot be undone, and name it on the
  button: "Delete 3 photos", not "OK".
- Never lose typing. Going back, rotating and failed requests all keep it.
- Fields set the right keyboard, autofill hints and next action. Errors appear under
  the field after the user leaves it, and say how to fix it.
- Coming back restores the scroll position, tab and filters.

## Fit
- Main actions within thumb reach. Content runs under the system bars, and controls
  stay inside `SafeArea`, clear of the keyboard.
- Wide windows get a different layout, not a stretched phone. Cap text at about 600
  pixels wide.
- Copy is short and specific. An empty screen says what goes here and how to start.

## Verify before finishing
- Run `dart "${CLAUDE_SKILL_DIR}/scripts/verify.dart"` from the project root. Fix
  every line it prints until it says `CLEAN`.
- Walk the main task and report the number of taps, and any you could remove.
- Check light, dark, double text size, the smallest phone, long names, no items and
  no network. Say which you ran and which you only reasoned about.

## Example
```dart
/// Answers the tap at once, saves behind it, and puts it back if that fails.
class FavouriteButton extends StatefulWidget {
  const FavouriteButton({super.key, required this.initial, required this.save});
  final bool initial;
  final Future<void> Function(bool value) save;

  @override
  State<FavouriteButton> createState() => _FavouriteButtonState();
}

class _FavouriteButtonState extends State<FavouriteButton> {
  late var _on = widget.initial;
  var _saving = false;

  Future<void> _toggle() async {
    if (_saving) return; // a double tap must not race itself
    final next = !_on;
    setState(() => _on = next); // before the network, not after
    HapticFeedback.selectionClick();
    _saving = true;
    try {
      await widget.save(next);
    } on Exception {
      if (!mounted) return;
      setState(() => _on = !next);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Couldn't save that."),
          action: SnackBarAction(label: 'Try again', onPressed: _toggle),
        ),
      );
    } finally {
      _saving = false;
    }
  }

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: _on ? 'Remove from favourites' : 'Add to favourites',
        isSelected: _on,
        onPressed: _toggle,
        icon: const Icon(Icons.favorite_border),
        selectedIcon: const Icon(Icons.favorite),
      );
}
```
