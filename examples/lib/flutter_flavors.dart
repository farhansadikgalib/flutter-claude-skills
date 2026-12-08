// #region skill
// Read once, here. Nothing else in the app calls fromEnvironment.
abstract final class Env {
  static const apiUrl = String.fromEnvironment('API_URL');
  static const name = String.fromEnvironment('ENV', defaultValue: 'dev');

  static void check() {
    if (apiUrl.isEmpty) {
      throw StateError('Run with --dart-define-from-file=env/$name.json');
    }
  }
}
// #endregion
