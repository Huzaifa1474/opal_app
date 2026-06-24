# Opal — Flutter UI Clone

A pixel-faithful Flutter rebuild of **9 screens** from the **Opal** focus & screen-time app.
Every screen lives in its own file under `lib/screens/`, and shared chrome
(status bar, footer, bottom nav, opal painter) is extracted into `lib/widgets/`
and `lib/painters/`.

## Screens

| # | File | What it is |
|---|------|------------|
| 1 | `lib/screens/welcome_screen.dart` | Welcome screen with a cluster of iridescent opals as the hero, "Get Started" CTA. |
| 2 | `lib/screens/welcome_emblem_screen.dart` | Welcome variant with a circular laurel wreath emblem ("THE FOCUS COMPANY / SISTE PERTURBATIONIBUS / MMXX"). |
| 3 | `lib/screens/phone_usage_screen.dart` | Onboarding step — "How much time do you spend on your phone?" hours slider. |
| 4 | `lib/screens/habit_selection_screen.dart` | Multi-select radio list of 8 habits to change. |
| 5 | `lib/screens/plan_usage_screen.dart` | "How do you plan to use Opal?" — 3 option cards (On my Own / Family / Friends). |
| 6 | `lib/screens/age_selection_screen.dart` | "How old are you?" — vertical wheel-style picker. |
| 7 | `lib/screens/blocks_screen.dart` | "Blocks" dashboard — Now card, Upcoming, Get More Done suggestions, active session bar, bottom nav. |
| 8 | `lib/screens/home_dashboard_screen.dart` | Main Opal home — glowing opal hero, stats bar (Focus / Screen Time / Culprits), Daily Insights, active session bar. |
| 9 | `lib/screens/work_time_session_screen.dart` | Work Time session detail with a mountain/lake background, remaining-time progress, Block List & Breaks cards, Take-a-Break / Stop-Session actions. |

## Folder structure

```
opal_app/
├── pubspec.yaml
├── analysis_options.yaml
├── .gitignore
├── README.md
└── lib/
    ├── main.dart                          ← entry point + named routes
    ├── theme/
    │   └── app_theme.dart                 ← palette + text styles
    ├── widgets/
    │   ├── ios_status_bar.dart            ← 9:41 · signal · wifi · battery
    │   ├── opal_footer.dart               ← "Opal  ·  curated by Mobbin"
    │   └── opal_bottom_nav.dart           ← 5-icon bottom tab bar
    ├── painters/
    │   └── opal_painter.dart              ← iridescent opal + mountain bg
    └── screens/
        ├── welcome_screen.dart            ← 1
        ├── welcome_emblem_screen.dart     ← 2
        ├── phone_usage_screen.dart        ← 3
        ├── habit_selection_screen.dart    ← 4
        ├── plan_usage_screen.dart         ← 5
        ├── age_selection_screen.dart      ← 6
        ├── blocks_screen.dart             ← 7
        ├── home_dashboard_screen.dart     ← 8
        └── work_time_session_screen.dart  ← 9
```

## Dependencies

| Package | Purpose |
|---------|---------|
| `flutter` (sdk) | core |
| `cupertino_icons` | iOS-style icons |
| `google_fonts` | Inter + Playfair Display |
| `flutter_svg` | reserved for SVG assets (not strictly required by the current build) |

## Running

```bash
# 1. From the project root:
flutter pub get

# 2. Run on a device or simulator:
flutter run                # iOS / Android / macOS / web — your choice

# 3. (Optional) Static analysis:
flutter analyze
```

## Navigation

Routes are wired through `lib/main.dart`:

```
/welcome  →  /welcome-emblem  →  /phone-usage  →  /habit  →  /plan  →  /age  →  /home
                                                                                  │
                                                                                  └→  /work-time
                                                       /blocks
```

Tap **Get Started** on screen 1 to walk through the onboarding flow,
or jump straight to any screen via `Navigator.pushNamed(context, '<route>')`.

## Design notes

* **Theme:** pure black background (`#000000`), white primary text, light-green
  accent (`#A8E6CF`) for "positive" CTAs, blue (`#0099FF`) for sliders/selections,
  pink (`#FF3B6B`) for destructive actions.
* **Hero visuals** (the opal cluster on screen 1, the glowing opal on screen 8,
  the mountain/lake background on screen 9) are rendered with `CustomPainter`
  rather than image assets, so the project ships with **zero binary assets**
  and works fully offline.
* **Status bar:** `IosStatusBar` replicates the iOS look (`9:41`, signal,
  Wi-Fi, battery) on every screen via `AnnotatedRegion<SystemUiOverlayStyle>`.
* **Bottom nav & footer** are shared widgets so every dashboard-style screen
  stays visually consistent.

## Customising

* Colors live in `lib/theme/app_theme.dart`.
* Typography is set with `google_fonts` (`Inter` for body, `Playfair Display`
  for the emblem serif). Swap them in `app_theme.dart` if you want different
  fonts.
* The opal painter (`lib/painters/opal_painter.dart`) exposes a `seed` param —
  bump it to regenerate patch positions.
