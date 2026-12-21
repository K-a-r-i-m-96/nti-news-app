# PROGRESS — Khabar News App

> Update this file whenever you stop working, switch models, hit a limit, or end
> a session. Keep it short and factual so the next session can continue without
> reading the whole chat history.

## Snapshot

- **Last updated:** 2026-12-21
- **Current focus:** polishing the API-driven Home / Explore screens
- **Status:** working, not finished

## Done

- [x] Project scaffold with Material app (`lib/main.dart`)
- [x] Splash screen -> Welcome screen -> Main screen navigation
- [x] `ArticleModel` with `fromJson` (category injected by the service)
- [x] `ArticleService.getArticles(category:)` using Dio + NewsAPI
- [x] `MainView` owns `homeFuture` / `exploreFuture` and the bottom navigation
- [x] Home screen: app bar, slider, "Most Popular" horizontal list from API
- [x] Explore screen: category chips, hero article, vertical article list
- [x] Article detail screen with network image + local fallback
- [x] Loading / error / empty states via `FutureBuilder`

## In progress

- [ ] Bookmark tab (UI shell only, list is commented out)
- [ ] Wiring real author/date into article widgets

## Next steps (in order)

1. Connect `SliderNews` to real articles instead of static assets.
2. Replace hardcoded `Harry Harper · Apr 12, 2023` in `ExploreArticle` and
   `ArticleView` with `articleAuthor` and a real date field on the model.
3. Implement bookmarks (storage choice not decided yet).
4. Add pull-to-refresh + retry on error.
5. [x] Move API keys out of source code and load them from `.env`.
6. Add a small test for `ArticleModel.fromJson`.

## Open questions / blockers

- Where should bookmarks be stored: `shared_preferences`, `sqflite`, or remote?
- Should Home and Explore share one future for the `general` category?
- NewsAPI free tier may reject requests from non-localhost origins in release.

## Session log

### 2026-12-21 — API key configuration
- Moved the NewsAPI and WeatherAPI keys to the ignored root `.env` file.
- Added `flutter_dotenv` loading, `.env.example`, and README setup instructions.
- `flutter test` passes; `flutter analyze` reports three unrelated existing infos.

### 2026-11-06 — documentation
- Added `AGENTS.md` and `PROGRESS.md`.
- No production code changed.

<!--
Template for the next session:

### YYYY-MM-DD — short title
- Model / limit note:
- What changed:
- What is left:
- Files touched:
- Anything the next session must know:
-->
