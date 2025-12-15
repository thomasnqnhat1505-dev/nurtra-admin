# Firestore Security Rules Update for Admin Collection

## Problem
Your app is now using the `admin` collection instead of `users`, but your Firestore security rules are still configured for the `users` collection. This is causing "Missing or insufficient permissions" errors.

## Solution
Update your Firestore security rules in the Firebase Console to allow access to the `admin` collection.

## Steps to Fix

1. **Go to Firebase Console**
   - Navigate to https://console.firebase.google.com
   - Select your project
   - Go to **Firestore Database** → **Rules** tab

2. **Update Your Security Rules**

   Replace your existing rules with the following (or update the collection name from `users` to `admin`):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Admin collection - users can only access their own document
    match /admin/{userId} {
      // Allow read/write if the user is authenticated and the userId matches their auth.uid
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Allow access to subcollections
      match /{document=**} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
    
    // If you still have the old "users" collection, you can keep those rules or remove them
    // match /users/{userId} {
    //   allow read, write: if request.auth != null && request.auth.uid == userId;
    //   match /{document=**} {
    //     allow read, write: if request.auth != null && request.auth.uid == userId;
    //   }
    // }
  }
}
```

3. **Publish the Rules**
   - Click **Publish** button in the Firebase Console
   - Wait for the rules to deploy (usually takes a few seconds)

## What This Does

- Allows authenticated users to read and write their own document in the `admin` collection
- The `userId` in the document path must match the authenticated user's `uid`
- Also allows access to all subcollections (like `bingeSurveys`, `bingeFreePeriods`, etc.) under the user's document
- Prevents users from accessing other users' data

## Testing

After updating the rules:
1. Restart your app
2. Try logging in again
3. The permission errors should be resolved

## Alternative: More Permissive Rules (For Development Only)

If you're still in development and want more permissive rules (NOT recommended for production):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // WARNING: This allows any authenticated user to read/write any document
    // Only use this for development/testing!
    match /admin/{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Important Notes

- ⚠️ **Never use permissive rules in production**
- Always ensure users can only access their own data
- Test your rules thoroughly before deploying to production
- Consider using Firebase Security Rules testing in the console

## Current Errors You're Seeing

The errors you're seeing indicate that:
- `fetchOvercomeCount()` - trying to read from `admin/{userId}` - **BLOCKED**
- `checkFirstBingeSurveyStatus()` - trying to read from `admin/{userId}` - **BLOCKED**
- `saveFCMToken()` - trying to write to `admin/{userId}` - **BLOCKED**

All of these will be resolved once you update your Firestore rules to allow access to the `admin` collection.

