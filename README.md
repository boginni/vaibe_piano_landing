# Vaibe Piano Landing

The landing page of [Vaibe Piano](https://github.com/boginni/vaibe_piano), a Flutter web
app in ten languages: English, Hindi, Chinese, Portuguese, Spanish, French, German,
Japanese, Korean and Russian.

`feature_support_lib` and `feature_lib` must be cloned next to this folder.

## Running it

```bash
flutter pub get
cd packages/app_l10n && flutter gen-l10n && cd ../..
cd packages/app_assets && dart run scripts/generate_sources.dart && cd ../..

flutter run -d chrome --dart-define-from-file=.env.debug             # this folder's texts
flutter run -d chrome --release --dart-define-from-file=.env.release # GitHub's texts
flutter build web --release --dart-define-from-file=.env.release     # build/web, to publish
```

| Key | What it does |
| --- | --- |
| `USES_LOCAL_FILES` | `true` shows only the files the page was built with, to try changes before pushing them |
| `BASE_URL` | Where the latest files are read from: the root of this repository's `main` branch |
| `IS_PRODUCTION` | `true` in the published page |

## Changing the page without publishing it again

These files are read from GitHub each time the page opens. Push to `main` and the page
changes within a few minutes (GitHub caches them for about five):

- `github_files/landing/<language>.json`: the texts of the page.
- `docs/releases.json`: the version and the download links.

The page first shows the copies it was built with, then the ones from GitHub. If GitHub
can't be reached, the copies stay. The repository has to be public, and these paths and
the branch name are part of the published page: don't rename them.

### Publishing a version of the app

Upload the files to a release of `vaibe_piano` and put their links in
`docs/releases.json`. A `url` of `null` shows "Coming soon".

```json
{ "platform": "linux", "url": "https://github.com/boginni/vaibe_piano/releases/download/v1.0.0/vaibe_piano_linux.tar.gz" }
```

`platform` is `linux`, `windows`, `macos` or `web`.

### Texts

- `image` in `showcases`: `sheet`, `sheetAndFalling`, `practice`, `levels` or `falling`.
- `icon` in `features`: `input`, `sound`, `metronome`, `fingering`, `hot_keys` or
  `audio_output`. Any other shows a music note.

Buttons and messages are in `packages/app_l10n` instead, and need a new build.

### Adding a language

Add `github_files/landing/<language>.json` and
`packages/app_l10n/lib/src/l10n/intl_<language>.arb`, then run `flutter gen-l10n`.

## Icon

`icons/vaibe_piano.svg` is the source, `icons/vaibe_piano_maskable.svg` the one that fills
the whole square, `icons/vaibe_piano_1024.png` the largest image.

## Checks

```bash
dart analyze    # with architecture_lints
flutter test
```
