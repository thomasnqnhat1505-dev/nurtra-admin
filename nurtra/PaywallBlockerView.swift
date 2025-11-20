//
//  PaywallBlockerView.swift
//  Nurtra V2
//
//  Created by AI Assistant
//

import SwiftUI
import SuperwallKit

struct PaywallBlockerView: View {
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @EnvironmentObject var authManager: AuthenticationManager
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.dismiss) private var dismiss
    @State private var hasShownPaywall = false
    
    var body: some View {
        ZStack {
            // Full-screen background to block interaction
            Color.black.opacity(0.95)
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Spacer()
                
                // Icon
                Image(systemName: "crown.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.yellow)
                
                // Title
                Text("Unlock Premium")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                // Subtitle
                Text("Continue your recovery journey with premium features")
                    .font(.body)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                
                Spacer()
                
                // Trigger paywall button
                Button {
                    print("👆 [PaywallBlockerView] 'View Premium Options' button tapped")
                    hasShownPaywall = true
                    subscriptionManager.showPaywall(for: "first_binge_survey")
                } label: {
                    HStack {
                        Image(systemName: "star.fill")
                        Text("View Options")
                            .font(.headline)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 32)
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            print("🟣 [PaywallBlockerView] View appeared")
            print("   isSubscribed: \(subscriptionManager.isSubscribed)")
            print("   paywallPresented: \(Superwall.shared.isPaywallPresented)")
        }
        .onChange(of: subscriptionManager.isSubscribed) { oldValue, newValue in
            print("🔄 [PaywallBlockerView] Subscription status changed: \(oldValue) → \(newValue)")
            // Dismiss immediately when user subscribes
            if newValue && !oldValue {
                print("✅ [PaywallBlockerView] User just subscribed! Auto-dismissing blocker...")
                hasShownPaywall = false // Reset for future if needed
                // The parent view (MainAppView) will handle the actual dismissal
            }
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            print("📱 [PaywallBlockerView] Scene phase changed: \(oldPhase) → \(newPhase)")
            
            // Refresh subscription status when app becomes active
            if newPhase == .active {
                print("🔄 [PaywallBlockerView] App became active - refreshing subscription status...")
                Task {
                    await subscriptionManager.checkSubscriptionStatus()
                }
            }
        }
        // Disable interaction with background
        .allowsHitTesting(true)
    }
}

#Preview {
    PaywallBlockerView()
        .environmentObject(SubscriptionManager())
        .environmentObject(AuthenticationManager())
}

