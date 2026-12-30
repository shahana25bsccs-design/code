# code

# THIRUVILA

**Celebrate Every Moment, Plan Every Tradition.**

## 1. Project Introduction

**THIRUVILA** is a Flutter Android application designed with a traditional Indian aesthetic (deep maroon, royal gold, warm cream, and white) to help individuals and families plan sacred festivals, weddings, and family functions. It organizes event details, checklists, tasks, family members, shopping lists, budgets, guests, and local reminders in a clean, cohesive Material 3 interface.

## 2. App Identity & Version

| Property | Value |
| --- | --- |
| **App Name** | `THIRUVILA` |
| **Package / Application ID** | `com.thiruvila.app` |
| **Namespace** | `com.thiruvila.app` |
| **Version** | `1.0.0+1` |
| **Platform** | Android (Flutter & Dart) |
| **Dart SDK Constraint** | `^3.12.2` |

## 3. Technologies & Dependencies

- **Flutter** `3.44.5` (stable) & **Dart** `3.12.2`
- **Material 3** with custom light and dark themes
- **Direct Dependencies (`pubspec.yaml`)**:
  - `flutter` (SDK)
  - `cupertino_icons: ^1.0.8`
  - `supabase_flutter: ^2.18.6`
  - `shared_preferences: ^2.5.6`
- **Dev Dependencies**:
  - `flutter_test` (SDK)
  - `flutter_lints: ^6.0.0`
- **State Management**: Built-in `ChangeNotifier` and `ListenableBuilder` singletons
- **Android Build**: Gradle Kotlin DSL (`build.gradle.kts`), JDK 17/21, Android SDK `36.1.0`

## 4. Implemented Screens & Features

| Screen | File | Key Implemented Features |
| --- | --- | --- |
| Splash | `lib/screens/splash_screen.dart` | Deep maroon radial backdrop, custom-painted mandala & lotus emblem, fade/scale animation, tagline, auto-navigation after 2.6s |
| Onboarding | `lib/screens/onboarding_screen.dart` | 3 pages (Festival Planning, Function Planning, Family Celebrations) with custom illustrations, **Skip**, **Next**, and **Get Started** buttons |
| Login | `lib/screens/login_screen.dart` | Email/password validation, password visibility toggle, Supabase sign-in with offline preview fallback |
| Register | `lib/screens/register_screen.dart` | Name, email, and password validation, visibility toggle, Supabase sign-up with metadata |
| Main Navigation | `lib/screens/main_navigation_screen.dart` | Material 3 `NavigationBar` with `IndexedStack` preserving state across **Home**, **Explore**, **My Plans**, and **Profile** |
| Home Dashboard | `lib/screens/home_screen.dart` | Personalized greeting banner, Upcoming Festivals carousel, Quick Actions grid, Planning Spaces, and My Plans summary |
| Explore Festivals | `lib/screens/explore_screen.dart` | Search bar, category filter chips (`All`, `Harvest`, `Lights`, `Devotional`, `Spring`), visual cards for Thai Pongal, Deepavali, Navaratri & Golu, Holi, and Onam |
| Festival Detail | `lib/screens/festival_detail_screen.dart` | Hero banner, festival description, key traditions, and **Plan `<Festival>`** action |
| Festival Planner | `lib/screens/festival_planner_screen.dart` | Festival dropdown, date picker, customizable task checklist, notes, saves to `PlansProvider` |
| Special Pongal & Diwali Planners | `lib/screens/special_festival_planner_screen.dart` | Dedicated presets for **Thai Pongal** & **Deepavali** with 5 sections (*Preparation Tasks*, *Decorations*, *Food & Sweets*, *Shopping*, *Pooja Arrangements*), add/edit/complete/delete tasks, progress bar |
| Function Planner | `lib/screens/function_planner_screen.dart` | Event type chips (*Birthday*, *Engagement*, *Baby Shower*, *Family Event*), name, date, venue, details, saves and displays function plans |
| Wedding Planner | `lib/screens/wedding_planner_screen.dart` | Editable title, wedding date, total budget (`₹`), allocated vs. remaining tracking, and 6 sections (*Venue*, *Catering*, *Decoration*, *Photography*, *Invitations*, *Clothing*) |
| My Plans | `lib/screens/my_plans_screen.dart` | Separate **Upcoming** and **Completed** tabs, category filters, **View** bottom sheet, **Edit** dialog, and **Delete** confirmation |
| Tasks | `lib/screens/tasks_screen.dart` | Add, edit, delete, and complete tasks with deadline and priority (*High*, *Medium*, *Low*), separate **Pending** and **Completed** tabs |
| Family Management | `lib/screens/family_management_screen.dart` | Add/edit/remove family members (name & relationship) and connect them to shared event plans |
| Shopping List | `lib/screens/shopping_list_screen.dart` | Item name, quantity, estimated price (`₹`), **Pending** and **Purchased** tabs, edit/delete actions |
| Budget & Expenses | `lib/screens/budget_screen.dart` | Set event budget, add categorized expenses, view total budget, spent amount, and remaining balance |
| Guest Management | `lib/screens/guest_management_screen.dart` | Guest name & contact details, RSVP status tracking (*Invited*, *Confirmed*, *Pending*), live count summary |
| Calendar & Reminders | `lib/screens/calendar_reminders_screen.dart` | `CalendarDatePicker` displaying event dates & task deadlines, local reminder scheduling with permission dialog |
| Profile | `lib/screens/profile_screen.dart` | Editable display name, email/offline status, Settings link, About tile, and Sign Out |
| Settings | `lib/screens/settings_screen.dart` | **English** / **தமிழ் (Tamil)** language switcher (persisted via `SharedPreferences`), notification toggle, and account sign-out |

## 5. Main Folder Structure

```text
THIRUVILA/
├── android/                  # Native Android configuration (com.thiruvila.app)
├── lib/
│   ├── main.dart             # App entry point, locale & Supabase initialization
│   ├── models/               # Expense, FamilyMember, Festival, FestivalPlan, Guest, ShoppingItem, TaskItem
│   ├── providers/            # Budget, Family, Guests, Locale, Plans, Shopping, Tasks providers
│   ├── screens/              # All 21 UI screens + screens.dart barrel export
│   ├── services/             # SupabaseService & NotificationService
│   ├── theme/                # AppColors, AppTextStyles, AppTheme
│   ├── utils/                # AppConstants, AppStrings (en/ta), SupabaseConfig
│   └── widgets/              # Reserved for reusable shared widgets
├── test/
│   └── widget_test.dart      # Navigation smoke test
├── .env.example              # Safe template for Supabase dart-define variables
├── .gitignore                # Excludes build artifacts, APKs, keystores, and secrets
└── pubspec.yaml              # Project metadata and dependencies
```

## 6. App Workflow & Navigation

```text
SplashScreen (2.6s)
  └── OnboardingScreen (3 pages, Skip / Get Started)
        └── LoginScreen <──> RegisterScreen
              └── MainNavigationScreen (Bottom Navigation with IndexedStack)
                    ├── HomeScreen ──────────> FunctionPlannerScreen
                    ├── ExploreScreen ───────> FestivalDetailScreen
                    │                            ├── SpecialFestivalPlannerScreen (Pongal / Deepavali)
                    │                            └── FestivalPlannerScreen (other festivals)
                    ├── MyPlansScreen ───────> FestivalPlannerScreen (New Plan FAB)
                    └── ProfileScreen ───────> SettingsScreen
```

## 7. UI Design

- **Color Palette (`lib/theme/app_colors.dart`)**:
  - Deep Maroon: `#5B0F1A` (primary), `#3E0810` (dark), `#7D1E2C` (light)
  - Royal Gold: `#C9A227` (primary), `#E0BD52` (bright), `#9A7612` (dark), `#F5E9C3` (soft)
  - Warm Cream & White: `#FBF6EC` (background), `#FFFFFF` (cards and inputs)
- **Typography (`lib/theme/app_text_styles.dart`)**: Serif display font for headings and AppBar titles paired with clean sans-serif body text.
- **Screenshots**: Not yet added to the repository.

## 8. Database & Authentication Details

- **Authentication**: Implemented via `SupabaseService` (`lib/services/supabase_service.dart`) supporting `signInWithEmail`, `signUpWithEmail`, `resetPassword`, and `signOut`.
- **Configuration**: Uses compile-time `--dart-define` values (`SUPABASE_URL` and `SUPABASE_ANON_KEY`) read in `lib/utils/supabase_config.dart`. No secret keys or `service_role` tokens are hardcoded or committed.
- **Offline Fallback**: When Supabase credentials are not provided, the app continues running gracefully in offline preview mode.
- **Data Storage**: App plans, tasks, family members, shopping items, expenses, guests, and reminders are currently stored in memory via `ChangeNotifier` providers. Language preference (`en` / `ta`) is persisted using `shared_preferences`.

## 9. Testing Results

Verified locally on the complete codebase:
- `flutter analyze`: **`No issues found!`**
- `flutter test`: **`All tests passed!`** (`SplashScreen navigates to OnboardingScreen and LoginScreen`)

## 10. APK Build Instructions & Output

```bash
flutter clean
flutter pub get
flutter build apk --release
```

- **Verified Release APK**: `build/app/outputs/flutter-apk/app-release.apk`
- **File Size**: `54,829,073` bytes (`52.3 MB`)
- **Signing Note**: Release builds currently use the debug keystore for testing (`signingConfigs.getByName("debug")`). Configure a private release keystore before publishing to the Google Play Store.
- **Windows Note**: `kotlin.incremental=false` is set in `android/gradle.properties` to avoid cross-drive (`C:\` Pub cache vs `D:\` project) Kotlin incremental compilation errors.

## 11. Future Improvements

- Persist plans, tasks, family members, shopping lists, budgets, and guests to Supabase Postgres tables with Row Level Security (RLS).
- Add native Android scheduled notifications (`flutter_local_notifications`).
- Wire quick-access buttons from the Home dashboard directly to `TasksScreen`, `FamilyManagementScreen`, `ShoppingListScreen`, `BudgetScreen`, `GuestManagementScreen`, `CalendarRemindersScreen`, and `WeddingPlannerScreen`.
- Expand Tamil (`ta`) translations across all secondary planner dialogs and sample data.
- Configure a production release keystore and add app screenshots to this README.

## 12. GitHub Repository Information

- **Repository**: https://github.com/shahana25bsccs-design/code.git
- **Default Branch**: `main`
- **Project Directory**: `THIRUVILA` (`com.thiruvila.app`)
