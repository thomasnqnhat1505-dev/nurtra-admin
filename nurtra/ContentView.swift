//
//  ContentView.swift
//  Nurtra Admin
//
//  Created by Giang Michael Dao on 10/27/25.
//

import FirebaseAuth
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @State private var isInitializing = true
    
    var body: some View {
        Group {
            if isInitializing {
                // Show loading screen
                ZStack {
                    Color.white.ignoresSafeArea()
                    ProgressView()
                }
            } else if authManager.isAuthenticated {
                    MainAppView()
            } else {
                LoginView()
            }
        }
        .task {
            // Give managers a moment to complete their async initialization
            try? await Task.sleep(nanoseconds: 50_000_000) // 0.05 seconds
            isInitializing = false
        }
        .onChange(of: authManager.isAuthenticated) { oldValue, newValue in
            if !newValue {
                // Immediately show login view on logout
                isInitializing = false
            }
        }
    }
}

struct MainAppView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @StateObject private var chatManager = ChatManager()
    @State private var showingSettings = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    headerSection
                    
                    // Admin Info Card
                    adminInfoCard
                    
                    // Quick Actions
                    quickActionsSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Admin Dashboard")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                            showingSettings = true
                    }) {
                        Image(systemName: "gearshape.fill")
                            .font(.title3)
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
                    .environmentObject(authManager)
            }
            .onAppear {
                chatManager.startListeningToChats()
            }
            .onDisappear {
                chatManager.stopListeningToChats()
            }
                }
            }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        HStack(spacing: 16) {
            // Admin Avatar
            ZStack {
                Circle()
                    .fill(Color.blue.gradient)
                    .frame(width: 60, height: 60)
                
                Image(systemName: "person.badge.shield.checkmark.fill")
                    .font(.title2)
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Welcome back!")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(authManager.user?.email ?? "Admin")
                    .font(.subheadline)
                        .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    // MARK: - Admin Info Card
    
    private var adminInfoCard: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Overview")
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
            }
            
            HStack(spacing: 16) {
                // Unread Messages Stat
                StatCard(
                    icon: "bubble.left.and.bubble.right.fill",
                    iconColor: .blue,
                    value: "\(chatManager.unreadCount)",
                    label: "Unread Messages"
                )
                
                // Total Chats Stat
                StatCard(
                    icon: "person.2.fill",
                    iconColor: .green,
                    value: "\(chatManager.chats.count)",
                    label: "Total Conversations"
                )
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
            }
    
    // MARK: - Quick Actions Section
    
    private var quickActionsSection: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Quick Actions")
                .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
            }
            
            // Messages Button
            NavigationLink(destination: ChatInboxView()) {
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.1))
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: "bubble.left.and.bubble.right.fill")
                            .font(.title3)
                            .foregroundColor(.blue)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("User Messages")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text("View and reply to user conversations")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    // Unread badge
                    if chatManager.unreadCount > 0 {
                        Text("\(chatManager.unreadCount)")
                                    .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.red)
                            .clipShape(Capsule())
                    }
                    
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    }
    
// MARK: - Stat Card Component

struct StatCard: View {
    let icon: String
    let iconColor: Color
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct SettingsView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @Environment(\.dismiss) private var dismiss
    @State private var showingDeleteConfirmation = false
    @State private var isDeleting = false
    
    var body: some View {
        NavigationView {
            List {
                accountSection
                accountActionsSection
                dangerZoneSection
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .alert("Delete Account", isPresented: $showingDeleteConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    Task {
                        await deleteAccount()
                    }
                }
            } message: {
                Text("Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently deleted.")
            }
        }
    }
    
    // MARK: - Sections
    
    @ViewBuilder
    private var accountSection: some View {
        Section {
            HStack {
                Image(systemName: "person.circle.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
                VStack(alignment: .leading) {
                    Text("Admin Account")
                        .font(.headline)
                    Text(authManager.user?.email ?? "Unknown")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            .padding(.vertical, 8)
        }
    }
    
    @ViewBuilder
    private var accountActionsSection: some View {
        Section {
            Button(action: {
                do {
                    try authManager.signOut()
                } catch {
                    print("Sign out error: \(error)")
                }
            }) {
                HStack {
                    Image(systemName: "arrow.right.square.fill")
                        .foregroundColor(.red)
                    Text("Sign Out")
                        .foregroundColor(.red)
                    Spacer()
                }
            }
        } header: {
            Text("Account")
        }
    }
    
    @ViewBuilder
    private var dangerZoneSection: some View {
        Section {
            Button(action: {
                showingDeleteConfirmation = true
            }) {
                HStack {
                    Image(systemName: "trash.fill")
                        .foregroundColor(.red)
                    Text("Delete Account")
                        .foregroundColor(.red)
                    Spacer()
                }
            }
            .disabled(isDeleting)
        } header: {
            Text("Danger Zone")
        } footer: {
            Text("This action cannot be undone. All your data will be permanently deleted.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    // MARK: - Helper Methods
    
    private func deleteAccount() async {
        isDeleting = true
        do {
            try await authManager.deleteAccount()
            dismiss()
        } catch {
            print("Error deleting account: \(error)")
        }
        isDeleting = false
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthenticationManager())
}
