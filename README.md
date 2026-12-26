# TAU-CSC 307 Holiday Practical Assignment

Four Flutter mobile apps created for **TAU-CSC 307: Mobile App Development with Flutter**, built with a cohesive Nordic Plum and Mint visual system and locally bundled `Sora` and `Roboto Mono` fonts.

## Student information

- **Full Name:** Adewumi Joshua Oluwaferanmi
- **Matric Number:** 25/10MSC146
- **Department:** Computer Science (300 Level)
- **Repository:** `tau-csc307-holiday-25-10msc146`
- **Flutter / Dart SDK:** Flutter 3.47.9 (stable) / Dart 3.13.7

## Project layout

```text
tau-csc307-holiday-25-10msc146/
├── README.md
├── app1_profile_card/       # App 1: Campus Profile (UI & Light/Dark Theme)
├── app2_unit_converter/     # App 2: Metric & GPA Studio (Unit & Widget Tests)
├── app3_expense_tracker/    # App 3: Spend Flow (Navigation, Filters & Dismissible)
└── app4_notes_app/          # App 4: Vault Notes (shared_preferences JSON Persistence)
```

## How to run

```bash
cd app1_profile_card   # or app2_unit_converter, app3_expense_tracker, app4_notes_app
flutter pub get
flutter test
flutter run
```

---

## App 1: Campus Profile (`app1_profile_card/`)

Responsive digital student profile featuring an aubergine top banner with an overlapping circular avatar, verified matric pill (`25/10MSC146`), 3-column academic strip, Computer Science bio and tags, grouped tap-to-copy contact rows, and a working Light/Dark theme switch.

| Light Theme | Dark Theme |
| :---: | :---: |
| ![App 1 Light](app1_profile_card/screenshots/01_profile_light.png) | ![App 1 Dark](app1_profile_card/screenshots/02_profile_dark.png) |

---

## App 2: Metric & GPA Studio (`app2_unit_converter/`)

Two-tab utility tool with a pill-styled `TabBar`:
- **Unit Converter:** Live conversions for Temperature (`°C`, `°F`, `K`), Length (`m`, `ft`, `cm`, `km`), and Weight (`kg`, `lb`, `g`) using chip unit selectors, unit swap, and live alternate-unit readouts.
- **CGPA Calculator:** Custom radial GPA gauge ring on a 5.0 scale, validated course form with tappable `A` to `F` grade pills, and removable course rows. Backed by 5 unit and widget tests (`flutter test`).

| Unit Converter | CGPA Calculator |
| :---: | :---: |
| ![App 2 Converter](app2_unit_converter/screenshots/01_unit_converter.png) | ![App 2 CGPA](app2_unit_converter/screenshots/02_cgpa_calculator.png) |

---

## App 3: Spend Flow (`app3_expense_tracker/`)

Multi-screen holiday budget tracker displaying net balance, income and expense tiles, and a multi-segment category spending bar. Supports filtering by type (`Income`/`Expense`) and category (`Food`, `Transport`, `Data`, `Other`), `Dismissible` swipe-to-delete with an Undo `SnackBar`, and a pushed `AddExpenseScreen` with `showDatePicker`.

| Budget Home | Add Entry |
| :---: | :---: |
| ![App 3 Home](app3_expense_tracker/screenshots/01_expense_home.png) | ![App 3 Add](app3_expense_tracker/screenshots/02_add_transaction.png) |

---

## App 4: Vault Notes (`app4_notes_app/`)

Offline notes and task manager persisted locally with `shared_preferences` (JSON `toJson`/`fromJson`). Includes real-time search across title and body, `All`/`Pinned`/`Active`/`Done` filter pills, a horizontal Pinned shelf carousel, completion checkboxes, delete Undo `SnackBar`, and a dedicated editor screen.

| Vault Home | Note Editor |
| :---: | :---: |
| ![App 4 Home](app4_notes_app/screenshots/01_notes_home.png) | ![App 4 Editor](app4_notes_app/screenshots/02_note_editor.png) |
