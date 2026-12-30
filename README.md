# code

# THIRUVILA

Celebrate Every Moment, Plan Every Tradition.

A Flutter Android application (`com.thiruvila.app`) with a traditional Indian theme (deep maroon, royal gold, cream, and white) for planning festivals, weddings, family functions, tasks, guests, shopping lists, budgets, and reminders.

## Features

- Splash screen & 3-page onboarding flow
- Login & Registration with Supabase authentication (works offline when unconfigured)
- Home dashboard with bottom navigation (`Home`, `Explore`, `My Plans`, `Profile`)
- Explore Festivals with search, category filters, and festival detail pages
- Festival Planner & dedicated Thai Pongal / Deepavali planners
- Function Planner & complete Wedding Planner with budget tracking
- My Plans (`Upcoming` & `Completed`), Task Management, Family Management
- Shopping List, Budget & Expenses, Guest Management
- Calendar & Local Reminders
- English & Tamil (`தமிழ்`) language support with persistence

## Running With Supabase

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-public-anon-key
```
