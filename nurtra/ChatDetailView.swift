//
//  ChatDetailView.swift
//  Nurtra Admin
//
//  Chat detail screen for individual conversations
//

import SwiftUI

struct ChatDetailView: View {
    let chat: Chat
    @ObservedObject var chatManager: ChatManager
    
    @State private var messageText = ""
    @State private var isSending = false
    @State private var showError = false
    @State private var errorMessage = ""
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            // Messages list
            messagesListView
            
            // Input bar
            messageInputBar
        }
        .navigationTitle(chat.userName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                VStack(spacing: 2) {
                    Text(chat.userName)
                        .font(.headline)
                    if let email = chat.userEmail {
                        Text(email)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .onAppear {
            chatManager.startListeningToMessages(chatId: chat.id)
            // Mark as read when viewing
            Task {
                await chatManager.markChatAsRead(chatId: chat.id)
            }
        }
        .onDisappear {
            chatManager.stopListeningToMessages()
        }
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }
    
    // MARK: - Messages List
    
    private var messagesListView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 8) {
                    // Date header for first message
                    if let firstMessage = chatManager.messages.first {
                        dateHeader(for: firstMessage.timestamp)
                    }
                    
                    ForEach(Array(chatManager.messages.enumerated()), id: \.element.id) { index, message in
                        // Show date header if day changed
                        if index > 0 {
                            let prevMessage = chatManager.messages[index - 1]
                            if !Calendar.current.isDate(message.timestamp, inSameDayAs: prevMessage.timestamp) {
                                dateHeader(for: message.timestamp)
                            }
                        }
                        
                        MessageBubbleView(message: message)
                            .id(message.id)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .onChange(of: chatManager.messages.count) { oldCount, newCount in
                // Scroll to bottom when new messages arrive
                if let lastMessage = chatManager.messages.last {
                    withAnimation(.easeOut(duration: 0.3)) {
                        proxy.scrollTo(lastMessage.id, anchor: .bottom)
                    }
                }
            }
            .onAppear {
                // Scroll to bottom on appear
                if let lastMessage = chatManager.messages.last {
                    proxy.scrollTo(lastMessage.id, anchor: .bottom)
                }
            }
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: - Date Header
    
    private func dateHeader(for date: Date) -> some View {
        Text(formatDateHeader(date))
            .font(.caption)
            .fontWeight(.medium)
            .foregroundColor(.secondary)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color(.systemGray5))
            .clipShape(Capsule())
            .padding(.vertical, 8)
    }
    
    private func formatDateHeader(_ date: Date) -> String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM d, yyyy"
            return formatter.string(from: date)
        }
    }
    
    // MARK: - Message Input
    
    private var messageInputBar: some View {
        VStack(spacing: 0) {
            Divider()
            
            HStack(spacing: 12) {
                // Text field
                TextField("Type a message...", text: $messageText, axis: .vertical)
                    .textFieldStyle(.plain)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .focused($isInputFocused)
                    .lineLimit(1...5)
                
                // Send button
                Button(action: sendMessage) {
                    ZStack {
                        Circle()
                            .fill(canSend ? Color.blue : Color.gray.opacity(0.3))
                            .frame(width: 36, height: 36)
                        
                        if isSending {
                            ProgressView()
                                .scaleEffect(0.8)
                                .tint(.white)
                        } else {
                            Image(systemName: "arrow.up")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                }
                .disabled(!canSend || isSending)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
        }
    }
    
    private var canSend: Bool {
        !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private func sendMessage() {
        guard canSend else { return }
        
        let textToSend = messageText
        messageText = ""
        isSending = true
        isInputFocused = false
        
        Task {
            do {
                try await chatManager.sendMessage(chatId: chat.id, message: textToSend)
                isSending = false
            } catch {
                isSending = false
                messageText = textToSend // Restore message on failure
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }
}

// MARK: - Message Bubble View

struct MessageBubbleView: View {
    let message: ChatMessage
    
    private var isAdmin: Bool {
        message.isFromAdmin
    }
    
    var body: some View {
        HStack {
            if isAdmin {
                Spacer(minLength: 60)
            }
            
            VStack(alignment: isAdmin ? .trailing : .leading, spacing: 4) {
                // Sender name (only for user messages)
                if !isAdmin, let senderName = message.senderName {
                    Text(senderName)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 4)
                }
                
                // Message bubble
                HStack(alignment: .bottom, spacing: 6) {
                    if isAdmin {
                        Spacer(minLength: 0)
                    }
                    
                    Text(message.message)
                        .font(.body)
                        .foregroundColor(isAdmin ? .white : .primary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(
                            isAdmin 
                                ? Color.blue
                                : Color(.systemGray5)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                    
                    if !isAdmin {
                        Spacer(minLength: 0)
                    }
                }
                
                // Timestamp
                Text(message.timestamp.messageTimestamp())
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 4)
            }
            
            if !isAdmin {
                Spacer(minLength: 60)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChatDetailView(
            chat: Chat(
                id: "preview",
                data: [
                    "userId": "user123",
                    "userName": "John Doe",
                    "userEmail": "john@example.com",
                    "lastMessage": "Hello!",
                    "lastSender": "user",
                    "unreadByAdmin": false,
                    "unreadByUser": false
                ]
            ),
            chatManager: ChatManager()
        )
    }
}

