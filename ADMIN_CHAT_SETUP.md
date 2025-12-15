# Admin Chat Functionality Setup

This document explains the chat functionality added to the admin app for communicating with users.

## Features

- **Inbox Screen**: View all user conversations sorted by most recent
- **Unread Indicators**: Highlighted chats with unread messages
- **Real-time Updates**: Live message syncing via Firestore listeners
- **Message Threading**: Full conversation view with date groupings
- **Push Notifications**: Notifies admins when users send messages
- **User Notifications**: Notifies users when admins reply

## Firestore Data Structure

### `/chats/{chatId}` - Chat Document

```javascript
{
  userId: "user_firebase_uid",           // User's Firebase Auth UID
  userName: "John Doe",                   // User's display name
  userEmail: "john@example.com",          // User's email (optional)
  userFCMToken: "fcm_token_here",         // For push notifications
  lastMessage: "Hello, I need help...",  // Last message preview
  lastSender: "user" | "admin",           // Who sent last message
  updatedAt: Timestamp,                   // Last activity timestamp
  unreadByAdmin: true | false,            // Has unread messages for admin
  unreadByUser: true | false,             // Has unread messages for user
  createdAt: Timestamp                    // When chat was created
}
```

### `/chats/{chatId}/messages/{messageId}` - Message Document

```javascript
{
  sender: "user" | "admin",              // Who sent the message
  senderId: "firebase_uid",              // Sender's Firebase Auth UID
  senderName: "John Doe",                // Sender's display name
  senderEmail: "john@example.com",       // Sender's email (optional)
  message: "Message content here...",    // The actual message
  timestamp: Timestamp                   // When message was sent
}
```

## Firestore Security Rules

Add these rules to your Firestore security rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Admin collection - admins can only access their own document
    match /admin/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      match /{document=**} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
    
    // Users collection - for regular app users
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      match /{document=**} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
    
    // Chats collection - admins can read/write all, users can only access their own
    match /chats/{chatId} {
      // Admins can read all chats
      allow read: if request.auth != null && 
        exists(/databases/$(database)/documents/admin/$(request.auth.uid));
      
      // Users can read their own chat
      allow read: if request.auth != null && 
        resource.data.userId == request.auth.uid;
      
      // Admins can write to any chat
      allow write: if request.auth != null && 
        exists(/databases/$(database)/documents/admin/$(request.auth.uid));
      
      // Users can create/update their own chat
      allow create, update: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
      
      // Messages subcollection
      match /messages/{messageId} {
        // Admins can read/write all messages
        allow read, write: if request.auth != null && 
          exists(/databases/$(database)/documents/admin/$(request.auth.uid));
        
        // Users can read messages in their own chat
        allow read: if request.auth != null && 
          get(/databases/$(database)/documents/chats/$(chatId)).data.userId == request.auth.uid;
        
        // Users can write messages to their own chat
        allow create: if request.auth != null && 
          get(/databases/$(database)/documents/chats/$(chatId)).data.userId == request.auth.uid &&
          request.resource.data.sender == "user" &&
          request.resource.data.senderId == request.auth.uid;
      }
    }
  }
}
```

## Cloud Functions

Two new Cloud Functions have been added:

### `onUserMessage`
- **Trigger**: When a new message is created in `/chats/{chatId}/messages/{messageId}`
- **Action**: If sender is "user", sends push notification to all admins
- **Notification Data**: Includes chatId, messageId, senderName

### `onAdminReply`
- **Trigger**: When a new message is created and sender is "admin"
- **Action**: Sends push notification to the user via their FCM token
- **Notification Data**: Includes chatId, admin name, message preview

## Deploying Cloud Functions

```bash
cd functions
npm install
firebase deploy --only functions
```

## Files Created

| File | Description |
|------|-------------|
| `nurtra/ChatManager.swift` | Firestore operations for chat functionality |
| `nurtra/ChatInboxView.swift` | Inbox screen showing all user chats |
| `nurtra/ChatDetailView.swift` | Individual conversation view |
| `functions/index.js` | Updated with chat notification triggers |

## How It Works

### From Admin App Perspective:

1. **Login**: Admin logs in and lands on dashboard
2. **Dashboard**: Shows unread message count and link to inbox
3. **Inbox**: Lists all chats sorted by `updatedAt` descending
4. **Unread Highlighting**: Chats with `unreadByAdmin: true` are highlighted
5. **Open Chat**: Tapping a chat opens the conversation view
6. **Mark as Read**: Chat is marked as read when opened
7. **Send Reply**: Admin types and sends a message
8. **Message Saved**: Message added to subcollection, parent chat updated
9. **User Notified**: Cloud Function sends push notification to user

### From User App Perspective (requires user app implementation):

1. **Start Chat**: User creates/opens a chat with their userId
2. **Send Message**: User sends a message (sender = "user")
3. **Admin Notified**: Cloud Function sends push notification to all admins
4. **Receive Reply**: When admin replies, user gets push notification
5. **View Reply**: User opens chat to see admin's response

## User App Integration

To integrate chat in the user app, you'll need to:

1. Create a chat document when user first messages:
```swift
let chatData: [String: Any] = [
    "userId": userId,
    "userName": userName,
    "userEmail": userEmail,
    "userFCMToken": fcmToken,
    "lastMessage": message,
    "lastSender": "user",
    "updatedAt": Timestamp(),
    "unreadByAdmin": true,
    "unreadByUser": false,
    "createdAt": Timestamp()
]
// Use userId as chatId for easy lookup
db.collection("chats").document(userId).setData(chatData, merge: true)
```

2. Send messages:
```swift
let messageData: [String: Any] = [
    "sender": "user",
    "senderId": userId,
    "senderName": userName,
    "message": messageText,
    "timestamp": Timestamp()
]
db.collection("chats").document(userId).collection("messages").addDocument(data: messageData)
```

3. Update parent chat after sending:
```swift
db.collection("chats").document(userId).updateData([
    "lastMessage": messageText,
    "lastSender": "user",
    "updatedAt": Timestamp(),
    "unreadByAdmin": true,
    "unreadByUser": false
])
```

## Testing

1. **Deploy Cloud Functions**: `firebase deploy --only functions`
2. **Update Firestore Rules**: Apply the security rules in Firebase Console
3. **Create Test Chat**: Manually create a chat document in Firestore
4. **Add Test Message**: Add a message to the messages subcollection
5. **Open Admin App**: You should see the chat in the inbox
6. **Send Reply**: Reply to the message and verify it's saved

## Troubleshooting

### "Permission denied" errors
- Ensure Firestore rules are updated for `chats` collection
- Verify admin document exists in `/admin/{adminUid}`

### Notifications not received
- Check FCM tokens are saved correctly
- Verify Cloud Functions are deployed
- Check Firebase Console logs for function errors

### Messages not loading
- Verify Firestore listener is active
- Check console for error messages
- Ensure network connectivity

