// Copies these skills into a Flutter project:
//   dart install.dart path/to/project
// The state-management skill is chosen from the project's pubspec.yaml.
import 'dart:io';

const stateLibraries = {
  'flutter_riverpod': 'state-management-riverpod',
  'hooks_riverpod': 'state-management-riverpod',
  'flutter_bloc': 'state-management-bloc',
  'get': 'state-management-getx',
};

// Only useful when the project depends on the package.
const needsPackage = {
  'go-router-nav': 'go_router',
  'flutter-firebase': 'firebase_core',
  'migrate-getx-to-bloc': 'get',
  'migrate-riverpod-3': 'flutter_riverpod',
};

void main(List<String> args) {
  final project = args.isEmpty ? '.' : args.first;
  final pubspec = File('$project/pubspec.yaml');
  if (!pubspec.existsSync()) {
    stderr.writeln('No pubspec.yaml in $project.');
    exit(2);
  }
  final text = pubspec.readAsStringSync();
  bool uses(String package) =>
      RegExp('^  $package:', multiLine: true).hasMatch(text);

  final state = {
    for (final MapEntry(:key, :value) in stateLibraries.entries)
      if (uses(key)) value,
  };
  if (state.length > 1) {
    print('Found several state libraries, so no state-management skill was '
        'installed. Copy the one you want: ${state.join(', ')}');
  } else if (state.isEmpty) {
    print('No state library found in pubspec.yaml.');
  }

  final plugins = Directory.fromUri(Platform.script.resolve('plugins/'));
  final skills = [
    for (final plugin in plugins.listSync().whereType<Directory>())
      ...Directory.fromUri(plugin.uri.resolve('skills/'))
          .listSync()
          .whereType<Directory>(),
  ];
  for (final skill in skills) {
    final name = skill.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
    final package = needsPackage[name];
    if (name.startsWith('state-management-') &&
            (state.length != 1 || !state.contains(name)) ||
        package != null && !uses(package)) {
      continue;
    }
    final target = Directory('$project/.claude/skills/$name');
    if (target.existsSync()) {
      print('kept       $name (already there)'); // it may hold local edits
      continue;
    }
    for (final file in skill.listSync(recursive: true).whereType<File>()) {
      final to = File('${target.path}/${file.path.substring(skill.path.length)}');
      to.parent.createSync(recursive: true);
      file.copySync(to.path);
    }
    print('installed  $name');
  }
}
