import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// #region skill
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
// #endregion
