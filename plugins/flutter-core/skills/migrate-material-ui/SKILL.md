---
name: migrate-material-ui
description: Move a Flutter app from package flutter/material.dart to the standalone material_ui package. Use when upgrading Flutter, go_router 18 or Riverpod, or when Theme, Scaffold or MaterialLocalizations is not found, or two types with the same name clash.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Steps
Material and Cupertino now live in the `material_ui` and `cupertino_ui` packages.
The old and new classes share names but are different types, so a half-migrated
app compiles and then fails to find its theme at run time.

1. Record the `flutter analyze` and `flutter test` results. Work on a branch.
2. Run `dart fix --apply --code=migrate_design_widgets`. It adds the package and
   rewrites the imports.
3. Grep `lib/` and `test/` for `package:flutter/material.dart` and
   `package:flutter/cupertino.dart`. Migrate all of it at once, tests included.
4. If the app uses `GlobalMaterialLocalizations` or `GlobalCupertinoLocalizations`,
   switch to the versions in the new packages.
5. For dependencies that still use the old import, wrap the app in
   `MaterialApp.builder` with `MaterialUiCompatibilityBridge`. Remove it once they
   have caught up.
6. Read the `material_ui` README for your version. This is recent and still moving.

## Verify before finishing
- The grep in step 3 finds nothing.
- `flutter analyze` and `flutter test` are no worse than the numbers from step 1.
- Open one screen per third-party UI package and check its colours and fonts.
