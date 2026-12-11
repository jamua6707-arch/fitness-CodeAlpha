# FitTrack — Fitness Tracker App (CodeAlpha Task 3)

FitTrack is a clean, offline-first fitness tracker built with **Flutter** and **Material 3**.
Log your workouts, steps and calories, set daily goals, and follow your **daily and weekly
progress** with animated rings, bar charts, line charts and streaks. All data is stored
locally in **SQLite** — no account or backend needed.

> Built for the **CodeAlpha Flutter / App Development Internship — Task 3: Fitness Tracker App**.

---

## ✨ Features

| Area | What it does |
|---|---|
| **Onboarding** | 3 illustrated intro pages with dot indicator, then name + daily goals (steps, calories, active minutes). Shown only on first launch. |
| **Dashboard** | Gradient greeting card, 3 animated progress rings vs. goals, today's stat cards, "This week" bar chart (Steps / Calories toggle with goal line), last 5 activities with "See all". Pull to refresh. |
| **Log activity** | Activity type chips with icons (Running, Walking, Cycling, Gym, Swimming, Yoga, Other), duration, calories, steps, date picker and note. Full validation with clear messages. Works in **Add** and **Edit** mode. |
| **History** | Activities grouped by day with daily totals, filter by activity type, tap to edit, **swipe to delete** with confirmation dialog + **Undo** SnackBar. |
| **Progress** | Goal streak, weekly totals with progress bars, daily averages, best day, and a trend line chart (Steps / Calories / Active minutes). |
| **Settings** | Edit name & goals, Light / Dark / System theme (persisted), clear all data (with confirmation), debug-only **Load sample data** for demos. |
| **UX** | 8-pt spacing system, 16-px rounded cards with soft shadows, empty / loading / error states everywhere, subtle entrance animations, responsive on small phones and tablets, light + dark themes. |

---

## 📸 Screenshots

| Onboarding | Setup | Dashboard | This week |
|:---:|:---:|:---:|:---:|
| ![Onboarding](screenshots/01_onboarding.png) | ![Setup](screenshots/02_setup.png) | ![Dashboard](screenshots/03_dashboard.png) | ![Weekly chart](screenshots/04_dashboard_week.png) |

| History | Progress | Trends | Settings |
|:---:|:---:|:---:|:---:|
| ![History](screenshots/05_history.png) | ![Progress](screenshots/06_progress.png) | ![Trend](screenshots/07_progress_trend.png) | ![Settings](screenshots/08_settings.png) |

| Log activity | Validation | Dark mode |
|:---:|:---:|:---:|
| ![Log activity](screenshots/09_log_activity.png) | ![Validation](screenshots/11_validation.png) | ![Dark](screenshots/10_dashboard_dark.png) |

> The screenshots were rendered from the real widgets with sample data. Replace them with
> device captures for your demo if you like.

---

## 🧰 Tech stack

| Purpose | Package |
|---|---|
| UI | Flutter, Dart 3, Material 3 via [`material_ui`](https://pub.dev/packages/material_ui) |
| State management | `flutter_riverpod` 3 |
| Local database | `sqflite` + `path` (repository pattern) |
| Charts | `fl_chart` |
| Icons | `font_awesome_flutter` |
| Fonts | `google_fonts` (Poppins headings, Inter body) |
| Animations | `flutter_animate` |
| Dates & numbers | `intl` |
| Illustrations | `flutter_svg` (original SVGs in `assets/illustrations/`) |
| App icon / splash | `flutter_launcher_icons`, `flutter_native_splash` |
| Testing | `flutter_test`, `sqflite_common_ffi` (in-memory SQLite) |
| Lints | `flutter_lints` + strict `analysis_options.yaml` (0 issues) |

> **Why `material_ui`?** Since Flutter 3.47 the Material library lives in the official
> `material_ui` package and `package:flutter/material.dart` is deprecated. Using the new
> package keeps `flutter analyze` at zero issues on the latest stable SDK.

---

## 🏗️ Architecture

Feature-first, with a strict separation between **UI → providers → repositories → SQLite**.
Widgets never touch the database.

```
Widget  ──watch──▶  Riverpod provider  ──calls──▶  ActivityRepository (interface)
                                                        │
                                                        ▼
                                          SqliteActivityRepository ──▶ sqflite
```

* **Repository pattern** — `ActivityRepository` / `ProfileRepository` are interfaces; the SQLite
  versions are one implementation. Swapping to Firebase means writing a new class and changing
  one provider.
* **Auto-refresh** — every write goes through `ActivityController`, which bumps a
  `dataRevisionProvider`. All read providers watch it, so the dashboard, history and progress
  screens update instantly after add / edit / delete / undo.
* **One source of truth for design** — colours (`AppColors`), spacing/radii/sizes/durations
  (`AppSpacing`, `AppRadius`, `AppSizes`, `AppDurations`), typography (`AppTextStyles`),
  strings (`AppStrings`) and assets (`AppAssets`). Each activity type and metric has a fixed
  colour + icon defined once in `activity_visuals.dart`.
* **Never crash on a missing image** — `AppIllustration` falls back to a large Font Awesome icon
  in a soft coloured circle.

### Folder structure

```
lib/
├── main.dart                      # Entry point (ProviderScope)
├── app.dart                       # MaterialApp, themes, AppGate (onboarding vs. home)
├── core/
│   ├── constants/                 # app_strings.dart, app_assets.dart
│   ├── theme/                     # app_colors, app_text_styles, app_theme, app_spacing,
│   │                              # activity_visuals (type/metric → icon + colour)
│   ├── utils/                     # date_utils, validators, formatters, streak_calculator
│   └── widgets/                   # StatCard, ProgressRing, PrimaryButton, EmptyState,
│                                  # SectionHeader, AppCard, ActivityTile, AsyncValueView, ...
├── data/
│   ├── database/database_helper.dart   # schema, indexes, migrations
│   ├── models/                    # activity, daily_goal, user_profile, daily/weekly summary
│   ├── repositories/              # activity_repository, profile_repository
│   └── seed/sample_data.dart      # demo data generator
├── features/
│   ├── onboarding/                # intro pages + profile setup
│   ├── dashboard/                 # rings, stats, weekly bar chart, recent list
│   ├── log_activity/              # add / edit form
│   ├── history/                   # grouped list, filters, swipe-to-delete
│   ├── progress/                  # streak, totals, insights, trend chart
│   ├── settings/                  # profile, theme, data management
│   └── shell/home_shell.dart      # NavigationBar + central "+" button
└── providers/                     # repository, profile and activity providers
test/
├── data/models_test.dart          # models, summaries, streak, validators
├── data/activity_repository_test.dart  # real SQLite (in-memory via FFI)
├── features/dashboard_screen_test.dart # dashboard widget test
├── features/app_flow_test.dart    # onboarding → add → edit → delete → undo → filter
└── helpers/fake_repositories.dart
assets/
├── illustrations/                 # original SVG illustrations
└── icon/                          # app icon + splash artwork
```

### Database schema

```sql
CREATE TABLE activities (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT NOT NULL,              -- running | walking | cycling | gym | swimming | yoga | other
  duration_min INTEGER NOT NULL,
  calories INTEGER NOT NULL,
  steps INTEGER NOT NULL DEFAULT 0,
  date TEXT NOT NULL,              -- yyyy-MM-dd (indexed)
  note TEXT,
  created_at INTEGER NOT NULL      -- epoch millis
);

CREATE TABLE user_profile (        -- single row, id = 1
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  step_goal INTEGER NOT NULL,
  calorie_goal INTEGER NOT NULL,
  minutes_goal INTEGER NOT NULL,
  theme_mode TEXT NOT NULL DEFAULT 'system'
);
```

Repository methods: `add`, `addAll`, `update`, `delete`, `clearAll`, `getByDate`,
`getRange(start, end)`, `getRecent`, `getAll(type)`, `getDailyTotals`, `getWeeklySummary`.

**Goal streak rule:** a day counts when the steps goal **or** the active-minutes goal is met.
Today doesn't break the streak until it's over.

---

## 🚀 How to run

**Requirements:** Flutter **3.47 or newer** (stable), an Android emulator / device or iOS simulator.

```bash
flutter pub get
```

```bash
flutter run
```

Optional — regenerate the app icon and splash screen after changing the artwork:

```bash
dart run flutter_launcher_icons
```

```bash
dart run flutter_native_splash:create
```

### Demo data

Run in **debug** mode, open **Settings → Load sample data** to fill the last 14 days with
realistic activities, so the charts look great for a demo video.

### Quality checks

```bash
flutter analyze
```

```bash
flutter test
```

Current status: `flutter analyze` → **No issues found**, `flutter test` → **27 tests passing**.

---

## 👤 Author

Built by a CodeAlpha intern as part of the **CodeAlpha Internship Program**.
#   f i t n e s s - C o d e A l p h a  
 