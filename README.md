# SmartCents - Personal Finance Management App

A cyberpunk-themed personal finance management application built with Flutter, featuring gamification, real-time data tracking, and comprehensive financial insights.

## Market Data & Analytics

- [Stock API service](lib/services/stock_api_service.dart): Alpha Vantage price and historical data, NewsAPI headlines and sentiment-based stock estimates.
- [Sentiment analyzer](lib/services/sentiment_analyzer.dart): weighted headline scoring and aggregation (rule-based, not an LLM).
- [Cache service](lib/services/cache_service.dart): time-limited local caching to reduce repeated API requests.

Market estimates are illustrative, not validated investment forecasts.

## 🎮 Key Features

### 1. **Dashboard Screen**
- **Welcome Message**: Personalized greeting with user's display name from Firebase Auth
- **Portfolio Overview**: Real-time display of total balance and net worth
- **Recent Transactions**: Quick view of latest 5 transactions with amounts and categories
- **Watchlist**: Track favorite financial instruments or savings goals
- **User Personalization**: Display name fetched from Firebase Authentication

### 2. **Transactions Screen**
- **Transaction Management**: Add, view, edit, and delete transactions
- **Quick Add Form**: Expandable quick transaction entry with:
  - Transaction type selector (Income/Expense)
  - Title input
  - Amount input with decimal support
  - Category dropdown (Food, Transport, Entertainment, Utilities, Shopping, Health, Education, Other)
  - One-click add button
- **Weekly Analysis Card**: 
  - Compare this week's spending vs. last week
  - Visual difference indicator with percentage change
  - Smart messaging (positive/negative/neutral)
  - Color-coded status (green for savings, orange for overspending)
- **Real-time Data**: All transactions synced with Firebase Firestore
- **Category Filtering**: Organize transactions by type

### 3. **Challenges Screen**
- **Gamified Challenge System**: Complete daily challenges to earn brownie points
- **User Stats Card**:
  - Current rank with emoji badge (8-tier system)
  - Brownie points display
  - Progress bar to next rank
  - Total challenges completed counter
- **Rank System** (8 Tiers):
  - 🌱 Beginner (0-50 pts)
  - 🔰 Novice (51-100 pts)
  - ⚡ Apprentice (101-200 pts)
  - 🎯 Expert (201-300 pts)
  - 💎 Master (301-400 pts)
  - 👑 Legend (401-500 pts)
  - 🔥 Ultra Legend (501-800 pts)
  - 🌟 Financial Guru (801+ pts)
- **Daily Challenges**:
  - Accept/Complete challenges to earn points
  - Visual status indicators (pending, accepted, completed)
  - Category tags for each challenge
  - Points reward display
  - Real-time sync with Firebase
- **Challenge Actions**:
  - Accept challenges to start tracking progress
  - Mark challenges as complete
  - Earn brownie points automatically
  - Rank progression with visual feedback

### 4. **Market Screen**
- **Cyberpunk Aesthetic**: Neon cyan and dark theme
- **Price Panels**: Real-time market data display
- **Sentiment Gauges**: Market sentiment visualization
- **News Feed**: Latest financial news and updates
- **Profile Icon**: Quick access to profile settings

### 5. **Profile Screen**
- **User Information Management**:
  - Display name editing with save/cancel options
  - Email display (read-only from Firebase)
  - Profile picture with circular avatar
- **App Settings**:
  - Notifications toggle
  - Currency selection (Indian Rupee ₹)
  - Language preference (English)
- **Help & Support**:
  - App guide access
  - Support options
- **Logout Functionality**: Secure logout with confirmation dialog

### 6. **App Guide Screen**
- **Comprehensive Documentation**: 6 main sections:
  - Getting Started
  - Managing Transactions
  - Understanding Challenges
  - Viewing Market Data
  - Profile Management
  - Tips & Tricks
- **Searchable Guide**: Real-time search across all guide sections
- **Detailed Instructions**: Step-by-step guidance for all features
- **Cyberpunk Styling**: Consistent theme with rest of app

### 7. **Navigation**
- **Bottom Navigation Bar**: 4 main tabs
  - Dashboard
  - Transactions
  - Challenges
  - Market
- **Profile Icon**: Available on all tabs for quick access to profile settings
- **AppBar Integration**: Consistent header with profile access

## 🎨 Design System

### Color Palette
- **Primary Cyan**: `#00E5FF` - Main accent color
- **Dark Background**: `#0A0A0A` - Primary background
- **Card Background**: `#1A1A1A` - Card surfaces
- **Success Green**: `#00E676` - Positive indicators
- **Warning Orange**: `#FF9100` - Caution indicators
- **Error Red**: `#FF5252` - Error states
- **Text Primary**: `#FFFFFF` - Main text
- **Text Secondary**: `#B0BEC5` - Secondary text
- **Text Cyan**: `#00E5FF` - Accent text

### UI Components
- **Cards**: 16px border radius, 1.5px cyan border, glow shadow effect
- **Buttons**: Cyan background with dark text, rounded corners
- **Input Fields**: Cyan borders, dark background, proper focus states
- **Progress Indicators**: Cyan color with smooth animations
- **Icons**: Consistent sizing and color scheme

## 🔧 Technical Stack

### Frontend
- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Riverpod (with StreamProvider for real-time data)
- **UI Components**: Material Design with custom theming

### Backend & Data
- **Authentication**: Firebase Authentication (Google Sign-In)
- **Database**: Firebase Firestore
- **Real-time Sync**: Riverpod StreamProviders for live data updates

### Architecture
- **Provider Pattern**: Riverpod for state management
- **Service Layer**: Dedicated services for challenges and transactions
- **Model Layer**: Strongly-typed data models with serialization
- **Screen Organization**: Modular screen components with separation of concerns

## 📱 Data Models

### User Stats
- Brownie Points (integer)
- Current Rank (string with emoji)
- Next Rank (string with emoji)
- Points to Next Rank (integer)
- Total Challenges Completed (integer)

### Transaction
- ID (unique identifier)
- Title (string)
- Amount (double)
- Type (income/expense)
- Category (string)
- Date (timestamp)
- Notes (optional string)

### Challenge
- ID (unique identifier)
- Title (string)
- Description (string)
- Category (string)
- Icon (emoji)
- Points (integer reward)
- Status (pending/accepted/completed)
- Goal Value (numeric)
- Current Progress (numeric)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest version)
- Dart SDK
- Firebase project setup
- Google Sign-In credentials

### Installation
1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Firebase credentials
4. Run locally with `flutter run --dart-define=ALPHA_VANTAGE_API_KEY=YOUR_KEY --dart-define=NEWS_API_KEY=YOUR_KEY` (replace placeholders locally). For production, keep provider secrets on a backend.

### Firebase Setup
- Enable Firestore Database
- Configure Firebase Authentication with Google Sign-In
- Set up security rules (see FIRESTORE_QUICK_FIX.txt for details)

## 📊 Features Breakdown by Screen

| Screen | Features | Data Source |
|--------|----------|-------------|
| Dashboard | Portfolio, Transactions, Watchlist, User Name | Firebase Auth, Firestore |
| Transactions | Add/Edit/Delete, Weekly Analysis, Categories | Firestore |
| Challenges | Daily Challenges, Rank System, Points, Stats | Firestore |
| Market | Price Data, Sentiment, News Feed | External API |
| Profile | User Info, Settings, Logout | Firebase Auth, Local |
| Guide | Searchable Documentation | In-app |

## 🎯 User Experience Highlights

- **Real-time Updates**: All data synced instantly via Firebase
- **Gamification**: Earn points and climb ranks through challenges
- **Personalization**: User name from Firebase Auth displayed throughout
- **Responsive Design**: Works seamlessly on all screen sizes
- **Dark Theme**: Easy on the eyes with cyberpunk aesthetic
- **Intuitive Navigation**: Clear tab-based navigation with quick profile access
- **Error Handling**: Graceful error states with retry options
- **Loading States**: Smooth loading indicators during data fetch

## 🔐 Security

- **Firebase Authentication**: Secure user authentication with Google Sign-In
- **Firestore Security Rules**: User-specific data access control
- **API credentials**: Configure market-data keys locally; do not commit real credentials. Client-side keys are not suitable for production secret storage.

## 📝 Code Quality

- **Lint-Free**: All Dart analyzer warnings resolved
- **Type-Safe**: Strongly-typed Dart code
- **Best Practices**: Follows Flutter and Dart conventions
- **Const Constructors**: Performance optimized with const where applicable
- **Proper Error Handling**: Try-catch blocks and error states

## 🧪 Testing

See `TESTING_GUIDE.md` for comprehensive testing instructions including:
- Quick checklist for all features
- Test scenarios for each screen
- Known limitations
- Performance notes
- Accessibility notes
- Deployment checklist

## 📚 Documentation

- `IMPLEMENTATION_COMPLETE.md` - Detailed implementation summary
- `TESTING_GUIDE.md` - Complete testing guide
- `FIRESTORE_QUICK_FIX.txt` - Firebase security rules setup

## 🎓 Learning Resources

The app demonstrates:
- Flutter best practices and patterns
- Riverpod state management
- Firebase integration
- Real-time data synchronization
- Gamification design patterns
- Material Design implementation
- Custom theme creation

## 📄 License

This project is part of the SmartCents personal finance management suite.

## 👨‍💻 Development

### Recent Updates
- ✅ Complete cyberpunk theme implementation
- ✅ User personalization with Firebase Auth
- ✅ Gamified challenge system with 8-tier rank system
- ✅ Weekly spending analysis
- ✅ Quick transaction entry form
- ✅ Comprehensive app guide with search
- ✅ Profile management screen
- ✅ All lint errors resolved
- ✅ Real-time data synchronization

### Future Enhancements
- Budget tracking and alerts
- Advanced analytics and reports
- Investment portfolio tracking
- Bill reminders and automation
- Multi-currency support
- Export functionality (CSV, PDF)
- Dark/Light theme toggle
- Biometric authentication
