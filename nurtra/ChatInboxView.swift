//
//  ChatInboxView.swift
//  Nurtra Admin
//
//  Inbox screen showing all user chats
//

import SwiftUI

struct ChatInboxView: View {
    @StateObject private var chatManager = ChatManager()
    @State private var selectedChat: Chat?
    
    var body: some View {
        NavigationStack {
            Group {
                if chatManager.isLoading && chatManager.chats.isEmpty {
                    loadingView
                } else if chatManager.chats.isEmpty {
                    emptyStateView
                } else {
                    chatListView
                }
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if chatManager.unreadCount > 0 {
                        Text("\(chatManager.unreadCount) unread")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.red)
                            .clipShape(Capsule())
                    }
                }
            }
            .refreshable {
                // Pull to refresh - listener will auto-update
            }
            .onAppear {
                chatManager.startListeningToChats()
            }
            .onDisappear {
                chatManager.stopListeningToChats()
            }
            .navigationDestination(item: $selectedChat) { chat in
                ChatDetailView(chat: chat, chatManager: chatManager)
            }
        }
    }
    
    // MARK: - Subviews
    
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            Text("Loading messages...")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "bubble.left.and.bubble.right")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("No Messages Yet")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("When users send messages, they'll appear here.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
    
    private var chatListView: some View {
        List {
            ForEach(chatManager.chats) { chat in
                ChatRowView(chat: chat)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedChat = chat
                    }
                    .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
            }
        }
        .listStyle(.plain)
    }
}

// MARK: - Chat Row View

struct ChatRowView: View {
    let chat: Chat
    
    var body: some View {
        HStack(spacing: 12) {
            // Avatar
            ZStack {
                Circle()
                    .fill(chat.unreadByAdmin ? Color.blue : Color.gray.opacity(0.3))
                    .frame(width: 50, height: 50)
                
                Text(chat.userName.prefix(1).uppercased())
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(chat.unreadByAdmin ? .white : .gray)
            }
            
            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(chat.userName)
                        .font(.headline)
                        .fontWeight(chat.unreadByAdmin ? .bold : .medium)
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Text(chat.updatedAt.chatTimestamp())
                        .font(.caption)
                        .foregroundColor(chat.unreadByAdmin ? .blue : .secondary)
                }
                
                HStack {
                    // Show sender prefix for last message
                    if chat.lastSender == "admin" {
                        Text("You:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Text(chat.lastMessage)
                        .font(.subheadline)
                        .foregroundColor(chat.unreadByAdmin ? .primary : .secondary)
                        .fontWeight(chat.unreadByAdmin ? .medium : .regular)
                        .lineLimit(2)
                    
                    Spacer()
                }
            }
            
            // Unread indicator
            if chat.unreadByAdmin {
                Circle()
                    .fill(Color.blue)
                    .frame(width: 10, height: 10)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray.opacity(0.5))
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Chat Hashable Extension

extension Chat: Hashable {
    static func == (lhs: Chat, rhs: Chat) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

#Preview {
    ChatInboxView()
}

