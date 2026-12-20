# Lint implementation

What happened when the new `architecture_lints` rules were turned on here (2026-12-20).

## Turned on

All 14 rules missing from `analysis_options.yaml` are now `true`: `assets_in_assets_package`,
`avoid_dart_io`, `avoid_if_wrapping_if`, `avoid_map_entry_pattern`, `avoid_negated_if`,
`avoid_nested_ternary`, `blank_line_around_collection_for`, `data_store_holds_state`,
`doc_comment_shape`, `factory_without_io`, `max_two_plain_checks`, `plain_collection_elements`,
`repository_methods_return_future`, `repository_takes_no_functions`.

`dart analyze`: from 4 issues before (32 once the new rules were on) down to 3, all left on purpose (see below).
`flutter test`: all 15 pass. Only code that tests reach was changed. The docs and renames don't change behaviour.

## Fixed

- `avoid_one_letter_names`: `_registerAll(GetIt i)` is now `GetIt locator`.
- `name_what_it_is`: `withAppTheme(usesCustomFont:)` is now `shouldUseCustomFont`. The `state` setter's `value` is now `newState`.
- `avoid_negated_if`: `!isOpened` is now `isOpened == false` (in `DeviceRuntimeDatasource`). In the showcase row, `!isImageFirst` is now a local, `isImageLast`.
- `plain_collection_elements`: `DownloadModel.listFromJson` filters first (`knownDownloadsJson`). The footer's `if (x case final x?)` is now `!= null`.
- `blank_line_around_collection_for`: added blank lines around the showcase `for` in `LandingSuccessComponent`.
- `avoid_nested_ternary`: `InverseBrightnessBuilder` now has an `oppositeTheme` local.
- `doc_comment_shape`: 17 docs rewritten in Flutter's shape (a summary with a `[reference]`, extra paragraphs tagged `QUIRK:`). Two "Null when there are no terms" docs on nullable callbacks were deleted, because the nullable type already says it.

## Left as they were

1. **`assets_in_assets_package`** on the root `pubspec.yaml`: `docs/releases.json` and
   `github_files/landing/` stay where they are on purpose. `CLAUDE.md` allows them as an exception ("except the files also read from GitHub").
   Published pages read those paths, and the bundled copy has to be the same file that GitHub serves. Moving them would break that.
   The lint has no way to allow exceptions. **Suggestion:** an allow-list in the
   options, or skip assets that a datasource also fetches by the same path.
2. **`avoid_widget_methods`** on `ThemeRegistryWidget.of`: this is the standard
   `InheritedWidget.of(context)` lookup, and it returns the inherited widget, not a new one to build.
   It looks like a false positive. **Suggestion:** exempt a static `of`/`maybeOf` on an `InheritedWidget`
   subclass that returns its own type.
3. **`doc_comment_shape`** on `packages/app_assets/lib/app_assets.dart`: the barrel starts with
   `/// GENERATED CODE - DO NOT MODIFY BY HAND` and `library;`, which come from
   `scripts/generate_sources.dart`. The file is generated but isn't named `.g.dart`, so the lint checks it.
   **Suggestion:** treat a `GENERATED CODE` header as exempt, or change the generator to write the marker as `//`. Then
   `avoid_comments` would need to let that marker through.

## Doubts

- `doc_comment_shape` is easy to satisfy mechanically. Most of the docs here explained "what null means", and the README
  says the real fix is "a method or a class for that case". I didn't do that refactor, because it touches entities shared with the JSON
  that published pages read. I rewrote the docs instead. `LandingStore.requestedLanguageCode` uses `QUIRK:` as its
  summary: it describes a real race between language answers, but it's the weakest fit.
- `isOpened == false` follows the lint's own advice, but `isOpened` reads oddly that way. An early
  `if (isOpened) return;` would also pass.

## Out-of-date text in `CLAUDE.md` (not edited)

- "Commands" says `dart analyze` shows "5 known lints (class_says_what, avoid_widget_methods)…". There are now 3, listed above.
- "Dependency injection" uses `DeviceRuntimeRepositoryImpl(i.get())` as its example, and `avoid_one_letter_names` now reports `i`.
