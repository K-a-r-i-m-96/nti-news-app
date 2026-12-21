# AGENTS.md — Khabar News App

Instructions for any AI agent working on this repository. Read this file first,
then read `PROGRESS.md` to see where the work stopped.

## What this project is

A Flutter news reader app ("Khabar") that fetches top headlines from NewsAPI and
displays them in Home / Explore / Article screens, with a placeholder Bookmark
tab.

## Stack

- Flutter + Dart (Material)
- `dio` for HTTP
- `google_nav_bar` for the bottom navigation
- `flutter_svg` for SVG assets
- No state-management package: plain `StatefulWidget` + `setState` + `FutureBuilder`

## Commands

```sh
flutter pub get
flutter analyze
dart format lib
flutter test
flutter run
```

Always run `flutter analyze` after changing Dart code. Prefer `dart format` on
the files you touched, not the whole repo.

## Structure

```text
lib/
├── main.dart                 # app entry, MaterialApp
├── models/                   # data classes (ArticleModel)
├── services/                 # API access (ArticleService)
├── views/                    # full screens
│   ├── splash_view.dart
│   ├── welcome_view.dart
│   ├── main_view.dart        # owns the Futures + IndexedStack
│   ├── home_view.dart
│   ├── explore_view.dart
│   ├── bookmark_view.dart
│   └── article_view.dart
└── widgets/                  # reusable UI pieces
```

## Data flow (do not break this)

1. `ArticleService.getArticles(category:)` calls NewsAPI `top-headlines` and
   returns `Future<List<ArticleModel>>`.
2. `ArticleModel.fromJson` maps the JSON. The API does **not** return a category,
   so the service injects it. Keep `articleCategory` non-nullable.
3. `MainView` stores the futures in state (`homeFuture`, `exploreFuture`) and
   passes them down. Do not `await` inside `initState`.
4. Widgets consume the future with `FutureBuilder` and handle three states:
   `waiting` -> spinner, `hasError` -> message, data -> list.
5. Changing a category calls `MainView.selectCategory`, which creates a **new**
   future inside `setState` so `FutureBuilder` refetches.

Rules:

- Never call the API directly from a widget. Go through `ArticleService`.
- Keep widgets null-safe: `?? 'Untitled article'`, `?? ''`, and `errorBuilder`
  for every `Image.network`.
- Guard `articles.first` with an `isEmpty` check.
- All images must have a local asset fallback.

## Conventions

- Use `const` constructors where possible.
- Pass the whole `ArticleModel` between screens; do not refetch by id.
- Keep existing indentation and naming (camelCase, private widgets with `_`).
- Do not reformat or rewrite unrelated files.

## Known issues / backlog

- API keys are loaded from the root `.env` file through `flutter_dotenv`.
  Keep real keys out of source control and use `.env.example` for placeholders.
- `SliderNews` uses static local images, not API data.
- `ExploreArticle` and `ArticleView` show a hardcoded author/date instead of
  `articleAuthor`.
- Bookmark tab is a placeholder; `lib/widgets/bookmark_articles_list.dart` is
  commented out.
- No retry, pull-to-refresh, or caching.
- `lib/widgets/navigation_bar_widget.dart` contains a large commented-out V1
  implementation; leave it alone unless asked.
- `lib/views/main_view.dart` has a commented-out `GNav` block; leave it alone.

## Guardrails

- Do not delete user code, commented blocks, or assets without explicit approval.
- Do not run `git push`, `rm`, `del`, or destructive commands.
- Do not add dependencies without asking.
- Keep changes small and focused on the current task.
