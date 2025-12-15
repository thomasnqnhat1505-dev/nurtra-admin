//
//  ChatManager.swift
//  Nurtra Admin
//
//  Created for admin chat functionality
//

import Foundation
import FirebaseFirestore
import FirebaseAuth
import Combine

// MARK: - Data Models

struct Chat: Identifiable {
    let id: String
    let userId: String
    let userName: String
    let userEmail: String?
    let lastMessage: String
    let lastSender: String
    let updatedAt: Date
    let unreadByAdmin: Bool
    let unreadByUser: Bool
    let userFCMToken: String?
    
    init(id: String, data: [String: Any]) {
        self.id = id
        self.userId = data["userId"] as? String ?? ""
        self.userName = data["userName"] as? String ?? "Unknown User"
        self.userEmail = data["userEmail"] as? String
        self.lastMessage = data["lastMessage"] as? String ?? ""
        self.lastSender = data["lastSender"] as? String ?? ""
        self.updatedAt = (data["updatedAt"] as? Timestamp)?.dateValue() ?? Date()
        self.unreadByAdmin = data["unreadByAdmin"] as? Bool ?? false
        self.unreadByUser = data["unreadByUser"] as? Bool ?? false
        self.userFCMToken = data["userFCMToken"] as? String
    }
}

struct ChatMessage: Identifiable {
    let id: String
    let sender: String // "admin" or "user"
    let senderId: String
    let senderName: String?
    let message: String
    let timestamp: Date
    
    var isFromAdmin: Bool {
        sender == "admin"
    }
    
    init(id: String, data: [String: Any]) {
        self.id = id
        self.sender = data["sender"] as? String ?? "user"
        self.senderId = data["senderId"] as? String ?? ""
        self.senderName = data["senderName"] as? String
        self.message = data["message"] as? String ?? ""
        self.timestamp = (data["timestamp"] as? Timestamp)?.dateValue() ?? Date()
    }
}

// MARK: - Chat Manager

@MainActor
class ChatManager: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var messages: [ChatMessage] = []
    @Published var isLoading = false
    @Published var error: String?
    
    private let db = Firestore.firestore()
    private var chatsListener: ListenerRegistration?
    private var messagesListener: ListenerRegistration?
    
    // MARK: - Admin Info
    
    var adminId: String? {
        Auth.auth().currentUser?.uid
    }
    
    var adminEmail: String? {
        Auth.auth().currentUser?.email
    }
    
    var adminName: String {
        Auth.auth().currentUser?.displayName ?? "Admin"
    }
    
    // MARK: - Inbox Methods
    
    /// Start listening to all chats in real-time
    func startListeningToChats() {
        isLoading = true
        error = nil
        
        // Remove existing listener
        chatsListener?.remove()
        
        chatsListener = db.collection("chats")
            .order(by: "updatedAt", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                guard let self = self else { return }
                
                self.isLoading = false
                
                if let error = error {
                    self.error = error.localizedDescription
                    print("❌ Error listening to chats: \(error.localizedDescription)")
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    self.chats = []
                    return
                }
                
                self.chats = documents.map { doc in
                    Chat(id: doc.documentID, data: doc.data())
                }
                
                print("📬 Loaded \(self.chats.count) chats")
            }
    }
    
    /// Stop listening to chats
    func stopListeningToChats() {
        chatsListener?.remove()
        chatsListener = nil
    }
    
    /// Get unread chat count
    var unreadCount: Int {
        chats.filter { $0.unreadByAdmin }.count
    }
    
    // MARK: - Chat Detail Methods
    
    /// Start listening to messages for a specific chat
    func startListeningToMessages(chatId: String) {
        messagesListener?.remove()
        messages = []
        isLoading = true
        
        messagesListener = db.collection("chats")
            .document(chatId)
            .collection("messages")
            .order(by: "timestamp", descending: false)
            .addSnapshotListener { [weak self] snapshot, error in
                guard let self = self else { return }
                
                self.isLoading = false
                
                if let error = error {
                    self.error = error.localizedDescription
                    print("❌ Error listening to messages: \(error.localizedDescription)")
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    self.messages = []
                    return
                }
                
                self.messages = documents.map { doc in
                    ChatMessage(id: doc.documentID, data: doc.data())
                }
                
                print("💬 Loaded \(self.messages.count) messages for chat \(chatId)")
            }
    }
    
    /// Stop listening to messages
    func stopListeningToMessages() {
        messagesListener?.remove()
        messagesListener = nil
    }
    
    /// Mark chat as read by admin
    func markChatAsRead(chatId: String) async {
        do {
            try await db.collection("chats").document(chatId).updateData([
                "unreadByAdmin": false
            ])
            print("✅ Marked chat \(chatId) as read by admin")
        } catch {
            print("❌ Error marking chat as read: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Send Message
    
    /// Send a message as admin
    func sendMessage(chatId: String, message: String) async throws {
        guard let adminId = adminId else {
            throw ChatError.notAuthenticated
        }
        
        let trimmedMessage = message.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedMessage.isEmpty else {
            throw ChatError.emptyMessage
        }
        
        let timestamp = Timestamp(date: Date())
        
        // Create message document
        let messageData: [String: Any] = [
            "sender": "admin",
            "senderId": adminId,
            "senderName": adminName,
            "senderEmail": adminEmail ?? "",
            "message": trimmedMessage,
            "timestamp": timestamp
        ]
        
        // Add message to subcollection
        try await db.collection("chats")
            .document(chatId)
            .collection("messages")
            .addDocument(data: messageData)
        
        // Update parent chat document
        try await db.collection("chats").document(chatId).updateData([
            "lastMessage": trimmedMessage,
            "lastSender": "admin",
            "updatedAt": timestamp,
            "unreadByUser": true,
            "unreadByAdmin": false
        ])
        
        print("✅ Admin sent message to chat \(chatId)")
    }
    
    // MARK: - Cleanup
    
    func cleanup() {
        stopListeningToChats()
        stopListeningToMessages()
    }
    
    deinit {
        chatsListener?.remove()
        messagesListener?.remove()
    }
}

// MARK: - Errors

enum ChatError: LocalizedError {
    case notAuthenticated
    case emptyMessage
    case sendFailed
    
    var errorDescription: String? {
        switch self {
        case .notAuthenticated:
            return "You must be logged in to send messages"
        case .emptyMessage:
            return "Message cannot be empty"
        case .sendFailed:
            return "Failed to send message"
        }
    }
}

// MARK: - Date Formatting Extension

extension Date {
    func chatTimestamp() -> String {
        let calendar = Calendar.current
        let now = Date()
        
        if calendar.isDateInToday(self) {
            // Today: show time only
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return formatter.string(from: self)
        } else if calendar.isDateInYesterday(self) {
            return "Yesterday"
        } else if let daysAgo = calendar.dateComponents([.day], from: self, to: now).day, daysAgo < 7 {
            // Within a week: show day name
            let formatter = DateFormatter()
            formatter.dateFormat = "EEEE"
            return formatter.string(from: self)
        } else {
            // Older: show date
            let formatter = DateFormatter()
            formatter.dateFormat = "MMM d"
            return formatter.string(from: self)
        }
    }
    
    func messageTimestamp() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: self)
    }
}

