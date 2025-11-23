//
//  ExperienceManager.swift
//  Nurtra V2
//
//  Created by AI Assistant on 11/20/25.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth
import Combine

@MainActor
class ExperienceManager: ObservableObject {
    @Published var currentXP: Int = 0
    @Published var currentLevel: Int = 1
    @Published var showLevelUp: Bool = false
    @Published var newLevel: Int = 1
    
    private let db = Firestore.firestore()
    private let baseXP: Double = 50.0
    private let multiplier: Double = 1.15
    
    // MARK: - Initialization
    
    init() {
        Task {
            await fetchXPAndLevel()
        }
    }
    
    // MARK: - XP Calculation
    
    /// Calculate XP required to reach a specific level
    func getXPForLevel(_ level: Int) -> Int {
        guard level > 1 else { return 0 }
        // Cumulative XP required to reach this level
        var totalXP = 0.0
        for i in 1..<level {
            totalXP += baseXP * pow(multiplier, Double(i - 1))
        }
        return Int(totalXP)
    }
    
    /// Calculate current level from total XP
    func calculateLevel(from xp: Int) -> Int {
        var level = 1
        var cumulativeXP = 0
        
        // Keep increasing level until we exceed the current XP
        while level <= 30 {
            let xpForNextLevel = Int(baseXP * pow(multiplier, Double(level - 1)))
            if cumulativeXP + xpForNextLevel > xp {
                break
            }
            cumulativeXP += xpForNextLevel
            level += 1
        }
        
        return level
    }
    
    /// Get XP progress for current level
    /// Returns: (current XP in level, XP needed for next level, progress percentage)
    func getXPProgress() -> (current: Int, required: Int, percentage: Double) {
        let currentLevelXP = getXPForLevel(currentLevel)
        let nextLevelXP = getXPForLevel(currentLevel + 1)
        let xpInCurrentLevel = currentXP - currentLevelXP
        let xpNeededForLevel = nextLevelXP - currentLevelXP
        
        let percentage = xpNeededForLevel > 0 ? Double(xpInCurrentLevel) / Double(xpNeededForLevel) : 0.0
        
        return (xpInCurrentLevel, xpNeededForLevel, percentage)
    }
    
    // MARK: - Firestore Methods
    
    /// Fetch XP and level from Firestore
    func fetchXPAndLevel() async {
        guard let userId = Auth.auth().currentUser?.uid else {
            print("⚠️ No user ID available for fetching XP and level")
            return
        }
        
        let docRef = db.collection("users").document(userId)
        
        do {
            let document = try await docRef.getDocument()
            if document.exists {
                let data = document.data()
                let xp = data?["totalXP"] as? Int ?? 0
                let level = data?["currentLevel"] as? Int ?? 1
                
                self.currentXP = xp
                self.currentLevel = level
                
                print("✅ Successfully fetched XP: \(xp), Level: \(level)")
            } else {
                // Create document with initial values
                try await docRef.setData([
                    "totalXP": 0,
                    "currentLevel": 1
                ], merge: true)
                self.currentXP = 0
                self.currentLevel = 1
                print("📝 Created new user XP data with initial values")
            }
        } catch {
            print("❌ Error fetching XP and level: \(error.localizedDescription)")
            self.currentXP = 0
            self.currentLevel = 1
        }
    }
    
    /// Add XP and check for level up
    /// Returns: true if user leveled up, false otherwise
    @discardableResult
    func addXP(_ amount: Int) async -> Bool {
        guard let userId = Auth.auth().currentUser?.uid else {
            print("⚠️ No user ID available for adding XP")
            return false
        }
        
        let docRef = db.collection("users").document(userId)
        
        do {
            let oldLevel = currentLevel
            let newXP = currentXP + amount
            let newLevel = calculateLevel(from: newXP)
            
            // Update Firestore atomically
            try await docRef.updateData([
                "totalXP": FieldValue.increment(Int64(amount)),
                "currentLevel": newLevel
            ])
            
            // Update local state
            self.currentXP = newXP
            self.currentLevel = newLevel
            
            print("✅ Added \(amount) XP. New total: \(newXP) XP, Level: \(newLevel)")
            
            // Check if level up occurred
            if newLevel > oldLevel {
                print("🎉 LEVEL UP! \(oldLevel) → \(newLevel)")
                self.newLevel = newLevel
                self.showLevelUp = true
                return true
            }
            
            return false
        } catch {
            print("❌ Error adding XP: \(error.localizedDescription)")
            return false
        }
    }
    
    /// Save XP and level to Firestore (used for initialization)
    func saveXPAndLevel() async {
        guard let userId = Auth.auth().currentUser?.uid else {
            print("⚠️ No user ID available for saving XP and level")
            return
        }
        
        let docRef = db.collection("users").document(userId)
        
        do {
            try await docRef.setData([
                "totalXP": currentXP,
                "currentLevel": currentLevel
            ], merge: true)
            print("✅ Successfully saved XP: \(currentXP), Level: \(currentLevel)")
        } catch {
            print("❌ Error saving XP and level: \(error.localizedDescription)")
        }
    }
    
    // MARK: - UI Helper Methods
    
    /// Dismiss level up notification
    func dismissLevelUp() {
        showLevelUp = false
    }
    
    /// Get total XP needed to reach level 30
    func getTotalXPForMaxLevel() -> Int {
        return getXPForLevel(31) // XP needed to reach level 31 (which is end of level 30)
    }
    
    /// Get XP breakdown for all levels (for debugging/testing)
    func getXPBreakdown() -> [(level: Int, xpRequired: Int, cumulative: Int)] {
        var breakdown: [(level: Int, xpRequired: Int, cumulative: Int)] = []
        for level in 1...30 {
            let xpForLevel = Int(baseXP * pow(multiplier, Double(level - 1)))
            let cumulative = getXPForLevel(level)
            breakdown.append((level: level, xpRequired: xpForLevel, cumulative: cumulative))
        }
        return breakdown
    }
}

