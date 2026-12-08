// Usage: dart verify.dart [flutter-project]. Suppress a line with // verify-ignore
import 'dart:io';

/// The layer a lib/ path belongs to: presentation, domain, data, core or ''.
String layerOf(String path) {
  if (path.startsWith('lib/core/')) return 'core';
  return RegExp(r'^lib/features/[^/]+/(presentation|domain|data)/')
          .firstMatch(path)?[1] ??
      '';
}

Iterable<Hit> check(String path, String src) sync* {
  final from = layerOf(path);
  if (from.isEmpty) return;
  for (final m in RegExp(r"""(?:import|export)\s+['"]([^'"]+)['"]""").allMatches(src)) {
    final uri = m[1]!;
    if (from == 'domain' &&
        uri.contains(RegExp(r'^package:(flutter|material_ui|flutter_riverpod|riverpod|flutter_bloc|bloc|get)/'))) {
      yield (m.start, 'domain/ must be plain Dart, found $uri');
      continue;
    }
    if (uri.startsWith('dart:')) continue;
    // Package imports of this app and relative imports both become lib/ paths.
    final target = uri.startsWith('package:')
        ? 'lib/${uri.substring(uri.indexOf('/') + 1)}'
        : Uri.parse(path).resolve(uri).path;
    final to = layerOf(target);
    if (from == 'presentation' && to == 'data' ||
        from == 'domain' && (to == 'data' || to == 'presentation') ||
        from == 'core' && target.startsWith('lib/features/')) {
      yield (m.start, '$from/ must not import $uri');
    }
  }
}

// ---- shared runner: edit tools/verify_runner.dart, then `python3 tools/check.py --sync` ----

typedef Hit = (int offset, String message);

/// Comments become spaces, so offsets and line numbers still match the file.
String stripComments(String src) => src.replaceAllMapped(
      RegExp(
        r"""'''[\s\S]*?'''|\"\"\"[\s\S]*?\"\"\"|'(?:\\.|[^'\\\n])*'|"(?:\\.|[^"\\\n])*"|//[^\n]*|/\*[\s\S]*?\*/""",
      ),
      (m) => m[0]!.startsWith('/')
          ? m[0]!.replaceAll(RegExp(r'[^\n]'), ' ')
          : m[0]!,
    );

/// Source from [start] to the bracket that closes the enclosing group. With
/// [oneArgument], stops at the first top-level comma or semicolon instead.
String group(String src, int start, {bool oneArgument = false}) {
  var depth = 0;
  for (var i = start; i < src.length; i++) {
    final c = src[i];
    if ('([{'.contains(c)) depth++;
    if (')]}'.contains(c) && --depth < 0) return src.substring(start, i);
    if (oneArgument && depth == 0 && ',;'.contains(c)) {
      return src.substring(start, i);
    }
  }
  return src.substring(start);
}

Iterable<Hit> find(String src, String pattern, String message) =>
    RegExp(pattern).allMatches(src).map((m) => (m.start, message));

/// Matches of [inner] inside the group or argument that follows [outer].
Iterable<Hit> findInside(
  String src,
  String outer,
  String inner,
  String message, {
  bool oneArgument = false,
}) sync* {
  for (final m in RegExp(outer).allMatches(src)) {
    final body = group(src, m.end, oneArgument: oneArgument);
    for (final n in RegExp(inner).allMatches(body)) {
      yield (m.end + n.start, message);
    }
  }
}

/// Calls matching [call] whose arguments lack [required].
Iterable<Hit> findMissing(
  String src,
  String call,
  String required,
  String message,
) sync* {
  for (final m in RegExp(call).allMatches(src)) {
    if (!group(src, m.end).contains(RegExp(required))) {
      yield (m.start, message);
    }
  }
}

void main(List<String> args) {
  final root = Directory(args.isEmpty ? '.' : args.first).absolute.path;
  final lib = Directory('$root/lib');
  if (!lib.existsSync()) {
    stderr.writeln('No lib/ in $root. Pass the Flutter project folder.');
    exit(2);
  }
  final found = <String>{};
  for (final file in lib.listSync(recursive: true).whereType<File>()) {
    final path =
        file.path.substring(root.length + 1).replaceAll(r'\', '/');
    if (!path.endsWith('.dart') ||
        path.endsWith('.g.dart') ||
        path.endsWith('.freezed.dart')) {
      continue;
    }
    final raw = file.readAsStringSync();
    final lines = raw.split('\n');
    for (final (offset, message) in check(path, stripComments(raw))) {
      final line = '\n'.allMatches(raw.substring(0, offset)).length;
      if (lines[line].contains('// verify-ignore')) continue;
      found.add('$path:${line + 1}: $message');
    }
  }
  if (found.isEmpty) {
    print('CLEAN');
    return;
  }
  (found.toList()..sort()).forEach(print);
  exit(1);
}
