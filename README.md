# THIRUVILA

**Chest Number:** `1124`  
**Tagline:** *Celebrate Every Moment, Plan Every Tradition.*  
**Platform:** Android (Flutter)  
**Package ID:** `com.thiruvila.app`  
**Latest Release:** `v1.0.0`  
**Status:** In Progress  
**APK Path:** [`apk/THIRUVILA.apk`](apk/THIRUVILA.apk)

---

## 1. Project Introduction

**THIRUVILA** is a Flutter Android application designed with a traditional Indian theme (deep maroon, royal gold, warm cream, and white) to help individuals and families organize festivals, weddings, and family functions effortlessly. It combines cultural warmth with practical planning tools in a clean, cohesive Material 3 interface.

## 2. Project Description

Managing Indian festivals and family celebrations involves coordinating rituals, dates, decorations, shopping lists, budgets, guests, and responsibilities across family members. **THIRUVILA** brings all of these activities into one structured mobile workspace—supporting both **English** and **Tamil (`தமிழ்`)** languages and working seamlessly in offline mode as well as with optional **Supabase** authentication.

## 3. Objectives

- Provide a dedicated, culturally inspired mobile planner for Indian festivals and family functions.
- Simplify event preparation with checklists, tasks, shopping lists, guest tracking, and budget monitoring.
- Enable families to coordinate celebrations together by linking family members to shared event plans.
- Support bilingual accessibility in **English** and **Tamil (`தமிழ்`)**.
- Ensure reliable Android performance and clean, maintainable Flutter & Dart architecture.

## 4. Main Features

- **Traditional Indian UI Theme** — Deep maroon (`#5B0F1A`), royal gold (`#C9A227`), warm cream (`#FBF6EC`), and pure white Material 3 design with light and dark modes.
- **Splash & Onboarding** — Custom-painted lotus/mandala splash screen and a 3-page onboarding flow with **Skip**, **Next**, and **Get Started** navigation.
- **Authentication (Supabase-Ready)** — Login and Registration with validation, password visibility toggle, and optional Supabase authentication with offline fallback.
- **Home Dashboard & Bottom Navigation** — Greeting banner, upcoming festivals carousel, quick actions, planning spaces, and state-preserving navigation across **Home**, **Explore**, **My Plans**, and **Profile**.
- **Explore Festivals** — Search and filter Indian festivals (*Thai Pongal*, *Deepavali*, *Navaratri & Golu*, *Holi*, *Onam*) with rich detail views.
- **Festival & Special Planners** — General Festival Planner plus dedicated **Thai Pongal** and **Deepavali** planners covering Preparation, Decorations, Food & Sweets, Shopping, and Pooja Arrangements.
- **Function & Wedding Planners** — Plan birthdays, engagements, baby showers, family events, and full weddings (Venue, Catering, Decoration, Photography, Invitations, Clothing) with budget tracking.
- **My Plans** — Separate **Upcoming** and **Completed** tabs with category filters plus **View**, **Edit**, and **Delete** options.
- **Task Management** — Add, edit, delete, and complete tasks with deadlines and priority levels (*High*, *Medium*, *Low*).
- **Family Management** — Manage family members (name & relationship) and connect them to shared event plans.
- **Shopping List** — Track items, quantities, estimated prices (`₹`), and *Pending* / *Purchased* status.
- **Budget & Expenses** — Set an event budget, record categorized expenses, and monitor total budget, spent amount, and remaining balance.
- **Guest Management** — Track guest names, contact details, RSVP status (*Invited*, *Confirmed*, *Pending*), and total guest count.
- **Calendar & Reminders** — Interactive date picker displaying event dates, task deadlines, and locally scheduled reminders with permission prompting.
- **English & Tamil Language Support** — Change language in Settings; preference persists across restarts via `shared_preferences`.

## 5. Application Modules

| Module | Location | Purpose |
| --- | --- | --- |
| Authentication | `lib/screens/login_screen.dart`, `register_screen.dart` | User sign-in, registration, validation, and Supabase integration |
| Navigation & Home | `lib/screens/main_navigation_screen.dart`, `home_screen.dart` | Bottom navigation shell and dashboard overview |
| Explore & Details | `lib/screens/explore_screen.dart`, `festival_detail_screen.dart` | Searchable festival catalog and tradition details |
| Festival Planning | `lib/screens/festival_planner_screen.dart`, `special_festival_planner_screen.dart` | General planner plus Thai Pongal & Deepavali presets |
| Function & Wedding Planning | `lib/screens/function_planner_screen.dart`, `wedding_planner_screen.dart` | Function forms and 6-category wedding planner with budget |
| My Plans | `lib/screens/my_plans_screen.dart` | Upcoming/Completed plan management (View, Edit, Delete) |
| Tasks | `lib/screens/tasks_screen.dart` | Standalone task manager with priority and deadlines |
| Family | `lib/screens/family_management_screen.dart` | Family members linked to shared event plans |
| Shopping | `lib/screens/shopping_list_screen.dart` | Festival & event shopping list with price totals |
| Budget & Expenses | `lib/screens/budget_screen.dart` | Event budget tracking and categorized expenses |
| Guests | `lib/screens/guest_management_screen.dart` | Guest list and RSVP count tracking |
| Calendar & Reminders | `lib/screens/calendar_reminders_screen.dart` | Date-based event/deadline viewer and local reminders |
| Profile & Settings | `lib/screens/profile_screen.dart`, `settings_screen.dart` | Profile editing, language switcher, notifications, logout |
| Services | `lib/services/supabase_service.dart`, `notification_service.dart` | Reusable Supabase client & local reminder service |

## 6. Technology Stack

- **Framework:** Flutter `3.44.5` (stable)
- **Language:** Dart `3.12.2` (`sdk: ^3.12.2`)
- **UI System:** Material 3 (Custom Traditional Indian Theme)
- **Backend / Auth:** `supabase_flutter: ^2.18.6` (optional, configured via `--dart-define`)
- **Local Storage:** `shared_preferences: ^2.5.6`
- **State Management:** Built-in `ChangeNotifier` & `ListenableBuilder`
- **Platform Build:** Android Gradle Kotlin DSL (`com.thiruvila.app`, SDK `36.1.0`)

## 7. Screenshots

*Screenshots will be added here in an upcoming update.*

## 8. Project Folder Structure

```text
THIRUVILA/
├── android/                  # Native Android configuration (com.thiruvila.app)
├── lib/
│   ├── main.dart             # App entry point, locale & Supabase initialization
│   ├── models/               # Data models (Festival, Plan, Task, Family, Shopping, Expense, Guest)
│   ├── providers/            # ChangeNotifier state providers
│   ├── screens/              # Application screens & navigation shell
│   ├── services/             # SupabaseService & NotificationService
│   ├── theme/                # AppColors, AppTextStyles, AppTheme
│   ├── utils/                # AppConstants, AppStrings (en/ta), SupabaseConfig
│   └── widgets/              # Reusable shared widgets
├── test/
│   └── widget_test.dart      # Widget smoke & navigation tests
├── .env.example              # Safe template for Supabase environment variables
├── .gitignore                # Excludes build outputs, APKs, keystores, and secrets
├── pubspec.yaml              # Project metadata and dependencies
└── README.md                 # Project documentation
```

## 9. Installation Instructions

1. **Install prerequisites:** Flutter SDK (`>= 3.44.x`), Dart SDK (`>= 3.12.x`), and Android Studio / Android SDK.
2. **Clone the repository:**
   ```bash
   git clone https://github.com/shahana25bsccs-design/code.git
   cd code
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```

## 10. How to Run the Application

- **Run in offline mode:**
  ```bash
  flutter run
  ```
- **Run with Supabase configured (optional):**
  ```bash
  flutter run \
    --dart-define=SUPABASE_URL=https://your-project.supabase.co \
    --dart-define=SUPABASE_ANON_KEY=your-public-anon-key
  ```
- **Verify code quality and tests:**
  ```bash
  flutter analyze
  flutter test
  ```

## 11. APK Download

- **Release:** `v1.0.0`
- **Download Path:** [Download THIRUVILA.apk](apk/THIRUVILA.apk)

*(Ensure `apk/THIRUVILA.apk` is uploaded to the repository path above when publishing the release APK.)*

## 12. APK Generation Commands

```bash
flutter clean
flutter pub get
flutter build apk --release
```

Generated APK location:
```text
build/app/outputs/flutter-apk/app-release.apk
```

## 13. Future Enhancements

- Cloud sync of plans, tasks, family members, shopping lists, budgets, and guests to Supabase Postgres with Row Level Security (RLS).
- Native scheduled Android push/local notifications (`flutter_local_notifications`).
- Direct quick-action shortcuts from the Home dashboard to all planning modules.
- Expanded Tamil (`ta`) translations across all secondary dialogs and sample content.
- Production release keystore signing and Play Store deployment.

## 14. Developer Information

- **Project Name:** THIRUVILA
- **Chest Number:** `1124`
- **Package ID:** `com.thiruvila.app`
- **GitHub Repository:** https://github.com/shahana25bsccs-design/code.git

## 15. Conclusion

**THIRUVILA** brings tradition and modern convenience together in a clean, well-structured Flutter Android application. With modular code, bilingual support, offline reliability, and optional Supabase integration, it provides a strong foundation for planning every festival and family celebration.
