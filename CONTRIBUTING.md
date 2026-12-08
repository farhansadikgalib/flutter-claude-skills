# Adding a skill

1. Copy `template/SKILL.md` to `plugins/flutter-core/skills/<name>/SKILL.md`. Use the folder name as `name`.
2. If it has Dart code, put the source in `examples/lib/<name_with_underscores>.dart`
   between `// #region skill` and `// #endregion`, leave an empty `dart` block in the
   skill, and run `python3 tools/check.py --sync`. That way every example compiles.
3. If a rule can be checked by machine, add `scripts/verify.dart`. Copy one from another
   skill and replace `check()`. Put bad code in `tests/fixtures/<name>/lib/` and the
   number of hits it should produce in `tests/fixtures/<name>/expected_hits`.
4. Add the skill to `README.md`.
5. Run the checks:

```bash
python3 tools/check.py
cd examples && dart run build_runner build && flutter analyze && flutter test
```

Goldens were made on macOS. On Linux, add `--exclude-tags golden`.
