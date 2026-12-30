# code

# THIRUVILA

**Celebrate Every Moment, Plan Every Tradition.**

THIRUVILA is a premium Flutter Android application (`com.thiruvila.app`) crafted with a traditional Indian aesthetic (deep maroon, royal gold, warm cream, and white). It helps families and organizers plan sacred festivals, grand weddings, family functions, tasks, guests, shopping lists, budgets, and reminders—all in one place.

---

## Features

- **Traditional Indian Theme** — Deep maroon (`#5B0F1A`), royal gold (`#C9A227`), cream (`#FBF6EC`), and white Material 3 design with light and dark mode support.
- **Splash & Onboarding** — Custom-painted lotus/mandala splash screen followed by a 3-page onboarding flow with **Skip**, **Next**, and **Get Started** navigation.
- **Authentication (Supabase-Ready)** — Login and Registration screens with validation, password visibility toggle, and optional Supabase auth (works seamlessly in offline mode when credentials are not configured).
- **Home Dashboard & Bottom Navigation** — Welcome banner, upcoming festivals carousel, quick actions, planning spaces, and smooth `IndexedStack` navigation across **Home**, **Explore**, **My Plans**, and **Profile**.
- **Explore Festivals** — Searchable, filterable catalog of popular Indian festivals (*Thai Pongal*, *Deepavali*, *Navaratri & Golu*, *Holi*, *Onam*) with rich detail pages.
- **Festival & Special Planners** — General Festival Planner plus dedicated **Thai Pongal** and **Deepavali** planners covering Preparation, Decorations, Food & Sweets, Shopping, and Pooja Arrangements.
- **Function & Wedding Planners** — Plan birthdays, engagements, baby showers, family events, and complete weddings (Venue, Catering, Decoration, Photography, Invitations, Clothing) with budget tracking.
- **My Plans** — Separate **Upcoming** and **Completed** tabs with category filters plus **View**, **Edit**, and **Delete** actions.
- **Task Management** — Add, edit, complete, and delete tasks with deadlines and priority levels (*High*, *Medium*, *Low*).
- **Family Management** — Manage family members (name & relationship) and connect them to shared event plans.
- **Shopping List** — Track items, quantities, estimated prices (`₹`), and *Pending* / *Purchased* status.
- **Budget & Expenses** — Set an event budget, record categorized expenses, and monitor total budget, spent amount, and remaining balance.
- **Guest Management** — Manage guest names, contact details, and RSVP counts (*Total*, *Invited*, *Confirmed*, *Pending*).
- **Calendar & Reminders** — Interactive date picker displaying event dates, task deadlines, and locally scheduled reminders with permission prompting.
- **Tamil & English Support** — Switch between **English** and **தமிழ் (Tamil)** in Settings; selection persists across app restarts.

---

## Technologies Used

- **Flutter** `3.44.5` & **Dart** `3.12.2`
- **Material 3** with custom traditional Indian theming
- **Supabase (`supabase_flutter`)** for optional authentication and backend database integration
- **Shared Preferences (`shared_preferences`)** for persisting language preferences
- **Built-in State Management** (`ChangeNotifier` & `ListenableBuilder`)
- **Android Native APK Support** (`com.thiruvila.app`, Gradle Kotlin DSL, JDK 17/21)

---

## Installation & Setup

### Prerequisites
- Flutter SDK (`>= 3.44.x`)
- Dart SDK (`>= 3.12.x`)
- Android Studio / Android SDK (for building and running on Android)

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/shahana25bsccs-design/code.git
   cd code
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app (offline mode)**
   ```bash
   flutter run
   ```

4. **Run the app with Supabase configured** *(optional)*
   ```bash
   flutter run \
     --dart-define=SUPABASE_URL=https://your-project.supabase.co \
     --dart-define=SUPABASE_ANON_KEY=your-public-anon-key
   ```
   > Never commit real API keys or `service_role` secrets. See `.env.example` for reference.

5. **Run checks and tests**
   ```bash
   flutter analyze
   flutter test
   ```

---

## Project Structure

```text
THIRUVILA/
├── android/                  # Native Android configuration (com.thiruvila.app)
├── lib/
│   ├── main.dart             # App entry point, locale & Supabase initialization
│   ├── models/               # Data models (Festival, Plan, Task, Family, Shopping, Expense, Guest)
│   ├── providers/            # ChangeNotifier providers for app state
│   ├── screens/              # All application screens & navigation shell
│   ├── services/             # SupabaseService & NotificationService
│   ├── theme/                # AppColors, AppTextStyles, AppTheme
│   ├── utils/                # AppConstants, AppStrings (en/ta), SupabaseConfig
│   └── widgets/              # Reusable UI widgets
├── test/
│   └── widget_test.dart      # Widget smoke & navigation tests
├── .env.example              # Safe environment variable template
├── .gitignore                # Flutter, Android, build & secret exclusions
└── pubspec.yaml              # Project metadata and dependencies
```

---

## APK Generation

1. **Clean and fetch dependencies**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Build the release APK**
   ```bash
   flutter build apk --release
   ```

3. **Output location**
   ```text
   build/app/outputs/flutter-apk/app-release.apk
   ```

> **Note:** On Windows, if your Pub cache (`C:\`) and project (`D:\`) are on different drives, `kotlin.incremental=false` is already set in `android/gradle.properties` to prevent Kotlin incremental cache errors. Before publishing to the Google Play Store, configure your own release signing keystore in `android/app/build.gradle.kts`.

---

## License

This project is maintained privately under `com.thiruvila.app`.
