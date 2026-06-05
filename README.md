# Spendly - AI-Powered Student Finance App

> Your AI-powered pocket money companion

A beautiful, fully functional Flutter fintech application designed specifically for students to manage their funds, create budgets, track expenses, and receive AI-powered financial insights.

---

## Features

### Authentication & Onboarding
- **Splash Screen** with animated logo and loading
- **3-step Onboarding** with "Save More", "Track Expenses", and "Smart AI Insights"
- **Get Started** screen with decorative elements
- **Login & Sign Up** with email/password validation
- **Social Login** integration (Google, Apple) - UI ready

### Home Dashboard
- **Personalized greeting** with user avatar
- **Total Balance card** (dark navy) with spending trend chart
- **AI Insight card** with personalized savings tips
- **Quick Actions**: Add Expense, Transfer, Insights, More
- **Recent Activity** with 15 demo transactions

### Budget Management
- **Budget Tracker** with monthly limit progress
- **Category Spending** breakdown (Food, Entertainment, Transport, Books, Bills)
- **Search & filter** budget categories
- **Add Budget** with category selection, amount, period (Monthly/Weekly/Yearly)
- **Budget Alerts** with configurable threshold

### Expense Tracking
- **Add Expense** with amount, category, date/time picker, description
- **AI-powered suggestions** based on spending history
- **4 categories**: Food, Transport, Shopping, Bills

### Money Transfer
- **Transfer between accounts** (Savings to Wallet)
- **Swap functionality** between source/destination
- **Transfer date picker** and note field
- **AI pattern recognition** for recurring transfers

### Savings Goals
- **Total Saved overview** with progress indicator
- **Active Goals** list with progress bars (MacBook, Tokyo Trip, Emergency Fund, Gaming Setup)
- **Visual progress tracking** with percentage and status text

### AI Insights Chat
- **Full chat interface** with Spendly AI
- **Simulated AI responses** with 1-second delay
- **Bold text parsing** for highlighted insights
- **Tip cards** with student-specific advice
- **Smart suggestions** based on spending patterns

### Profile & Settings
- **Profile card** with avatar, university, membership tier
- **Personal Info** (name, email, phone, DOB)
- **Linked Banks** (Chase, Wells Fargo with masked numbers)
- **Security** (Face ID, 2FA, Passcode, Login History)
- **App Preferences** (Currency, Theme, Language, Notifications)
- **More Options** (Scheduled Payments, Currency Converter, Export Data, Help)
- **Premium upgrade** card

---

## Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter 3.x** | Cross-platform UI framework |
| **Dart** | Programming language |
| **flutter_bloc** | State management |
| **GoRouter** | Declarative routing |
| **Firebase Core** | Backend platform (ready for integration) |
| **Firebase Auth** | Authentication (ready for integration) |
| **Cloud Firestore** | Database (ready for integration) |
| **fl_chart** | Data visualization & charts |
| **lucide_icons** | Icon library |
| **intl** | Date & number formatting |
| **shared_preferences** | Local storage |

---

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── config/
│   ├── colors.dart                    # App color palette
│   ├── constants.dart                 # Route names & constants
│   ├── routes.dart                    # GoRouter configuration
│   ├── theme.dart                     # MaterialApp theme
│   └── typography.dart                # Text styles
├── core/
│   └── utils/
│       ├── currency_formatter.dart    # Currency formatting
│       ├── date_formatter.dart        # Date/time formatting
│       └── mock_data.dart             # Demo data (15 transactions, 5 budgets, 4 goals, etc.)
├── data/
│   └── models/
│       ├── ai_message_model.dart
│       ├── bank_account_model.dart
│       ├── budget_model.dart
│       ├── savings_goal_model.dart
│       ├── transaction_model.dart
│       └── user_model.dart
└── presentation/
    ├── screens/                       # 21 screens organized by feature
    │   ├── splash/
    │   ├── onboarding/
    │   ├── auth/
    │   ├── home/
    │   ├── budget/
    │   ├── expense/
    │   ├── transfer/
    │   ├── savings/
    │   ├── ai_insights/
    │   └── profile/
    └── widgets/
        ├── home/                      # BalanceCard, QuickActions, SpendingChart, RecentActivityList
        └── shared/                    # AppBottomNav
```

---

## Screenshots Reference

The app is built to match these 21 UI designs exactly:

| Screen | File |
|--------|------|
| Splash Screen | `Splash Screen.png` |
| Onboarding 1-3 | `Onboarding 1.png`, `Onboarding 2.png`, `Onboarding 3.png` |
| Get Started | `Get Started.png` |
| Login / Sign Up | `Login.png`, `Sign Up.png` |
| Home Dashboard | `Home Dashboard.png` |
| Recent Activity | `Recent Activity.png` |
| Budget Tracker | `Expense & Budget Screens.png` |
| Add Expense | `Add Expense Screen.png` |
| Transfer | `Transfer Screen.png` |
| Add Budget | `Add Budget Screen.png` |
| Savings Goals | `Savings Goals Screen.png` |
| AI Insights | `AI Insights Screen.png` |
| Profile | `Profile Screen.png` |
| Personal Info | `Personal Info Screen.png` |
| Linked Banks | `Linked Banks Screen.png` |
| Security | `Security Screen.png` |
| Preferences | `App Preferences Screen.png` |
| More Options | `More Options Screen.png` |

---

## Getting Started

### Prerequisites
- Flutter SDK >= 3.3.0
- Dart SDK >= 3.3.0
- Android Studio / VS Code with Flutter extension

### Installation

```bash
# Clone the repository
git clone <repo-url> spendly

# Navigate to project
cd spendly

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Firebase Setup (Optional)
1. Create a Firebase project at [firebase.google.com](https://firebase.google.com)
2. Add Android/iOS apps to your Firebase project
3. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Place them in the respective platform directories
5. Uncomment Firebase initialization code in `main.dart`

---

## Architecture

The app follows **Clean Architecture** principles with:
- **Feature-first** folder organization
- **BLoC pattern** for state management (ready for integration)
- **Repository pattern** for data access (interfaces defined)
- **Mock data layer** for immediate demo/testing
- **Firebase-ready** data models with toJson/fromJson

---

## Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| Primary | `#FF8C42` | Buttons, accents, highlights |
| Background | `#FFF9F0` | App background |
| Surface Dark | `#1C1C2E` | Balance cards, profile cards |
| Text Primary | `#1F1F1F` | Headlines, body text |
| Text Secondary | `#8E8E93` | Subtitles, captions |
| Success | `#4CAF50` | Positive amounts, badges |
| Error | `#EF5350` | Negative amounts, errors |

---

## Navigation Flow

```
Splash → Onboarding → Get Started → Login/Signup → Home
                                                        ↓
                    ┌───────────────────────────────────┼───────────┐
                    ↓                                   ↓           ↓
                  Budget                             Savings    Profile
                    ↓                                   ↓           ↓
              Add Budget                            AI Chat   Personal Info
              Add Expense                                       Linked Banks
              Transfer                                          Security
                                                                Preferences
                                                                More Options
```

---

## Demo Data

The app includes comprehensive mock data:
- **1 user** (Alex Johnson, Stanford student)
- **15 transactions** across 8 categories
- **5 budget categories** with realistic spending
- **4 savings goals** with varied progress
- **4 AI chat messages** demonstrating insights
- **2 linked bank accounts**

---

## Next Steps for Production

1. **Connect Firebase**: Initialize Firebase Auth, Firestore, and Cloud Functions
2. **Implement BLoCs**: Wire up flutter_bloc for real state management
3. **Add OpenAI Integration**: Connect the AI chat to OpenAI API
4. **Add Push Notifications**: Firebase Cloud Messaging for budget alerts
5. **Bank Integration**: Plaid or similar for real bank connections
6. **Add Charts**: More detailed spending analytics with fl_chart
7. **Offline Support**: Hive or Isar for local caching
8. **Unit/Widget Tests**: Comprehensive test coverage

---

## License

MIT License - see LICENSE file for details.

---

Built with ❤️ for students everywhere.
