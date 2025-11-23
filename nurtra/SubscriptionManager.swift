import Foundation
import SuperwallKit
import Combine
import StoreKit
import FirebaseAuth
import FirebaseFirestore

@MainActor
class SubscriptionManager: ObservableObject {
    @Published var isSubscribed = false
    @Published var subscriptionStatus: SuperwallKit.SubscriptionStatus = .unknown
    @Published var availableProducts: [StoreKit.Product] = []
    
    private var cancellables = Set<AnyCancellable>()
    private var authStateListener: AuthStateDidChangeListenerHandle?
    
    // Product IDs - Must match StoreKit configuration and App Store Connect
    private let productIDs = [
        "com.psycholabs.nurtra.monthly",
        "com.psycholabs.nurtra.yearly"
    ]
    
    init() {
        print("🔵 [SubscriptionManager] Initializing...")
        
        // Listen for auth state changes to reset subscription on logout
        authStateListener = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            Task { @MainActor in
                guard let self = self else { return }
                
                if user == nil {
                    // User logged out, reset subscription state
                    print("🔄 [SubscriptionManager] User logged out, resetting subscription state")
                    self.reset()
                } else {
                    // User logged in, check subscription status
                    print("🔄 [SubscriptionManager] User logged in, checking subscription status")
                    await self.checkSubscriptionStatus()
                }
            }
        }
        
        // Check initial subscription status
        Task {
            await checkSubscriptionStatus()
            await loadProducts()
        }
        
        // Listen for subscription status changes
        Superwall.shared.$subscriptionStatus
            .receive(on: DispatchQueue.main)
            .sink { [weak self] status in
                guard let self = self else { return }
                let previousStatus = self.subscriptionStatus
                
                self.subscriptionStatus = status
                
                // When Superwall status changes, re-check with StoreKit validation
                Task { @MainActor in
                    await self.checkSubscriptionStatus()
                }
                
                // Log status changes
                if previousStatus != status {
                    print("🔄 [SubscriptionManager] Superwall subscription status changed: \(previousStatus) → \(status)")
                    print("   Triggering full validation check with StoreKit...")
                }
            }
            .store(in: &cancellables)
    }
    
    deinit {
        if let listener = authStateListener {
            Auth.auth().removeStateDidChangeListener(listener)
        }
    }
    
    func checkSubscriptionStatus() async {
        print("🔍 [SubscriptionManager] Checking subscription status...")
        
        // Check if user is authenticated
        guard let userId = Auth.auth().currentUser?.uid else {
            print("⚠️ [SubscriptionManager] No authenticated user, setting isSubscribed to false")
            await MainActor.run {
                self.isSubscribed = false
                self.subscriptionStatus = .unknown
            }
            return
        }
        
        // First, validate against actual StoreKit transactions
        let hasActiveStoreKitSubscription = await checkStoreKitSubscription()
        
        // Then check if the current user has subscription ownership
        let userOwnsSubscription = await checkUserSubscriptionOwnership(userId: userId)
        
        // Then get Superwall's status
        let status = await Superwall.shared.subscriptionStatus
        
        await MainActor.run {
            let previousStatus = self.subscriptionStatus
            let previousSubscribed = self.isSubscribed
            
            self.subscriptionStatus = status
            
            // Only mark as subscribed if BOTH Superwall reports active AND StoreKit confirms
            let superwallReportsActive = { () -> Bool in
                if case .active = status {
                    return true
                }
                return false
            }()
            
            // User is only subscribed if ALL THREE conditions are met:
            // 1. StoreKit confirms an active subscription (device-level)
            // 2. Superwall reports active status
            // 3. Current user owns the subscription (user-level)
            self.isSubscribed = hasActiveStoreKitSubscription && superwallReportsActive && userOwnsSubscription
            
            print("📊 [SubscriptionManager] Status check:")
            print("   User ID: \(userId)")
            print("   Superwall status: \(status)")
            print("   StoreKit has active subscription: \(hasActiveStoreKitSubscription)")
            print("   User owns subscription: \(userOwnsSubscription)")
            print("   Final isSubscribed: \(self.isSubscribed)")
            
            if previousStatus != status {
                print("🔄 [SubscriptionManager] Status updated: \(previousStatus) → \(status)")
            }
            
            // If device has subscription but user doesn't own it, save ownership
            if hasActiveStoreKitSubscription && !userOwnsSubscription {
                print("💾 [SubscriptionManager] Device has subscription but user doesn't own it. Saving ownership...")
                Task {
                    await self.saveSubscriptionOwnership(userId: userId)
                }
            }
        }
    }
    
    /// Check for active subscriptions directly through StoreKit
    private func checkStoreKitSubscription() async -> Bool {
        print("🔍 [SubscriptionManager] Checking StoreKit for active subscriptions...")
        
        // Check all current entitlements
        for await result in Transaction.currentEntitlements {
            switch result {
            case .verified(let transaction):
                // Check if this is an auto-renewable subscription
                if transaction.productType == .autoRenewable {
                    // Verify it's one of our subscription product IDs
                    if productIDs.contains(transaction.productID) {
                        print("✅ [SubscriptionManager] Found verified active subscription: \(transaction.productID)")
                        return true
                    }
                }
            case .unverified(let transaction, let error):
                print("⚠️ [SubscriptionManager] Unverified transaction: \(transaction.productID), error: \(error)")
                continue
            }
        }
        
        print("ℹ️ [SubscriptionManager] No active StoreKit subscriptions found")
        return false
    }
    
    /// Load subscription products from App Store
    func loadProducts() async {
        print("🛒 [SubscriptionManager] Loading products: \(productIDs)")
        do {
            let products = try await StoreKit.Product.products(for: productIDs)
            await MainActor.run {
                self.availableProducts = products.sorted { product1, product2 in
                    // Sort by price, monthly first
                    product1.price < product2.price
                }
                print("✅ [SubscriptionManager] Loaded \(products.count) products:")
                for product in self.availableProducts {
                    print("   - \(product.displayName): \(product.displayPrice)")
                }
            }
        } catch {
            print("❌ [SubscriptionManager] Failed to load products: \(error.localizedDescription)")
        }
    }
    
    /// Register a purchase with Superwall
    /// Note: Superwall handles purchases automatically through StoreKit integration.
    /// This method is kept for potential future use or external purchase tracking.
    func registerPurchase(productId: String, transactionId: String) {
        // Superwall automatically tracks purchases through StoreKit
        // No manual registration needed
    }
    
    /// Trigger a paywall for a specific feature
    func showPaywall(for feature: String) {
        print("🎯 [SubscriptionManager] showPaywall called for feature: '\(feature)'")
        print("   Current subscription status: \(subscriptionStatus), isSubscribed: \(isSubscribed)")
        print("   Paywall already presented: \(Superwall.shared.isPaywallPresented)")
        
        // Check if paywall is already being presented
        guard !Superwall.shared.isPaywallPresented else {
            print("⚠️ [SubscriptionManager] Paywall already presented, skipping duplicate presentation")
            return
        }
        
        // Register the placement - Superwall will present paywall if campaign is configured
        print("📢 [SubscriptionManager] Registering placement '\(feature)' with Superwall...")
        Superwall.shared.register(placement: feature)
        print("✅ [SubscriptionManager] Placement registered. Superwall will present paywall if campaign is configured.")
        
        // Set up periodic status checks to catch purchases immediately
        Task {
            // Check after 1 second
            try? await Task.sleep(nanoseconds: 1_000_000_000)
            await checkSubscriptionStatus()
            
            // Check again after 3 seconds
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            await checkSubscriptionStatus()
            
            // Check again after 6 seconds
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            await checkSubscriptionStatus()
            
            print("✅ [SubscriptionManager] Completed periodic status checks")
        }
    }
    
    /// Force refresh subscription status immediately
    func forceRefreshSubscriptionStatus() async {
        print("🔄 [SubscriptionManager] Force refreshing subscription status...")
        await checkSubscriptionStatus()
    }
    
    /// Check if the current user owns an active subscription in Firestore
    private func checkUserSubscriptionOwnership(userId: String) async -> Bool {
        let db = Firestore.firestore()
        let docRef = db.collection("users").document(userId)
        
        do {
            let document = try await docRef.getDocument()
            
            if document.exists,
               let data = document.data(),
               let hasSubscription = data["hasActiveSubscription"] as? Bool,
               hasSubscription == true {
                
                // Check if subscription is still valid (not expired)
                if let expirationTimestamp = data["subscriptionExpiresAt"] as? Timestamp {
                    let expirationDate = expirationTimestamp.dateValue()
                    let isExpired = expirationDate < Date()
                    
                    if isExpired {
                        print("⚠️ [SubscriptionManager] User subscription record is expired")
                        return false
                    }
                    
                    print("✅ [SubscriptionManager] User owns active subscription (expires: \(expirationDate))")
                    return true
                } else {
                    // No expiration date means subscription is active
                    print("✅ [SubscriptionManager] User owns active subscription (no expiration)")
                    return true
                }
            }
            
            print("ℹ️ [SubscriptionManager] No subscription ownership found for user")
            return false
        } catch {
            print("❌ [SubscriptionManager] Error checking subscription ownership: \(error.localizedDescription)")
            return false
        }
    }
    
    /// Save subscription ownership to Firestore for the current user
    private func saveSubscriptionOwnership(userId: String) async {
        let db = Firestore.firestore()
        let docRef = db.collection("users").document(userId)
        
        // Get the current subscription details from StoreKit
        var productId: String?
        var expirationDate: Date?
        
        for await result in Transaction.currentEntitlements {
            switch result {
            case .verified(let transaction):
                if transaction.productType == .autoRenewable && productIDs.contains(transaction.productID) {
                    productId = transaction.productID
                    expirationDate = transaction.expirationDate
                    break
                }
            case .unverified:
                continue
            }
        }
        
        guard let productId = productId else {
            print("⚠️ [SubscriptionManager] No active subscription to save")
            return
        }
        
        var subscriptionData: [String: Any] = [
            "hasActiveSubscription": true,
            "subscriptionProductId": productId,
            "subscriptionUpdatedAt": Timestamp(date: Date())
        ]
        
        if let expiration = expirationDate {
            subscriptionData["subscriptionExpiresAt"] = Timestamp(date: expiration)
        }
        
        do {
            try await docRef.setData(subscriptionData, merge: true)
            print("✅ [SubscriptionManager] Subscription ownership saved for user")
            
            // Re-check subscription status to update UI
            await checkSubscriptionStatus()
        } catch {
            print("❌ [SubscriptionManager] Error saving subscription ownership: \(error.localizedDescription)")
        }
    }
    
    /// Reset subscription state (called on logout)
    func reset() {
        print("🔄 [SubscriptionManager] Resetting subscription state")
        self.isSubscribed = false
        self.subscriptionStatus = .unknown
        self.availableProducts = []
    }
}
