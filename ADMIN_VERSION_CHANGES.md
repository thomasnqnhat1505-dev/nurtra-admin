# Admin Version Changes

This document summarizes the changes made to convert the Nurtra app into an admin version.

## Changes Made

### 1. Firestore Database Collection Change
- **Changed from**: `users` collection
- **Changed to**: `admin` collection
- **Files modified**:
  - `FirestoreManager.swift` - Updated all Firestore queries to use 'admin' collection
  - `AuthenticationManager.swift` - Updated all Firestore queries to use 'admin' collection

### 2. Simplified Home Screen
- **Removed features**:
  - Timer display and controls
  - XP progress bar and level system
  - Urge win count
  - Recent binge-free periods
  - Daily tasks button
  - Craving button
  - Contact us button
  - Subscription/paywall checks
  - Onboarding survey flow
  - Binge survey flow

- **What's kept**:
  - Login/authentication (Google, Apple, Email)
  - Basic settings button
  - Database connectivity

### 3. Simplified Settings View
- **Removed sections**:
  - Subscription status and management
  - Subscription plans
  - App blocking features
  - Onboarding survey restart
  - Legal links

- **What's kept**:
  - Account information display (with "Admin Account" label)
  - Sign out functionality
  - Delete account functionality

### 4. Updated Main App File
- **Removed environment objects**:
  - `TimerManager`
  - `SubscriptionManager`
  - `ExperienceManager`

- **What's kept**:
  - `AuthenticationManager`
  - `FirestoreManager`

### 5. Current App Flow

1. **Login Screen**: Users can sign in with Google, Apple, or Email
2. **Home Screen**: Simple blank screen with:
   - Admin shield icon
   - "Admin Dashboard" title
   - "Welcome to the admin version" message
   - Settings gear icon in top-right
3. **Settings**: Basic account management only

## What This App Now Does

✅ **Authentication**: Full login/signup functionality
✅ **Database**: Stores admin users in Firestore under 'admin' collection
✅ **Account Management**: Sign out and delete account

## What This App No Longer Does

❌ Timer functionality
❌ XP/leveling system
❌ Subscription/paywall system
❌ Surveys and questionnaires
❌ Daily tasks and craving management
❌ App blocking features

## Files That Still Exist But Are Not Used

The following feature files still exist in the project but are not referenced:
- `TimerManager.swift`
- `SubscriptionManager.swift`
- `ExperienceManager.swift`
- `OnboardingSurveyView.swift`
- `BingeSurveyView.swift`
- `CravingView.swift`
- `PaywallBlockerView.swift`
- `DailyTasksView.swift`
- `QuizView.swift`
- `StoryView.swift`
- `LessonData.swift`
- `QuizData.swift`

These files can be safely deleted if desired, but they won't affect the app's functionality since they're not imported or used anywhere in the simplified code.

## Testing Checklist

- [ ] Login with email/password
- [ ] Login with Google
- [ ] Login with Apple
- [ ] Verify user is created in 'admin' collection in Firestore
- [ ] View settings
- [ ] Sign out
- [ ] Delete account
- [ ] Verify blank home screen appears after login

