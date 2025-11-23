<!-- 3a952a1d-fefe-4b0b-b714-75e7bffc5dd5 5b720cfc-cd98-403c-b730-e9ff7ed474dd -->
# XP and Leveling System Implementation

## Overview

Create a progression system with 30 levels where users earn XP for:

- Starting a timer: 4 XP
- Overcoming a craving: 10 XP

XP requirements will use an exponential curve to make later levels progressively harder.

## Implementation Plan

### 1. Create XP/Level Manager (`ExperienceManager.swift`)

- New `@MainActor` class to manage XP and level state
- Calculate XP requirements for each level using exponential formula
- Methods: `addXP(_ amount: Int)`, `getXPForLevel(_ level: Int)`, `getCurrentLevel()`, `getXPProgress()`
- Store `currentXP` and `currentLevel` in Firestore under user document
- Handle level-up detection and trigger notifications

### 2. Update FirestoreManager

- Add methods: `saveXPAndLevel(xp: Int, level: Int)`, `fetchXPAndLevel()`
- Store `totalXP` and `currentLevel` fields in user document

### 3. Update AuthenticationManager

- Add `@Published var experienceManager: ExperienceManager?`
- Initialize ExperienceManager when user authenticates
- Fetch XP/level data on login

### 4. Integrate XP Rewards

- **Timer Start**: In `ContentView.swift` (line 332-353), call `experienceManager.addXP(4)` when timer starts
- **Overcome Cravings**: In `CravingView.swift` (line 424), call `experienceManager.addXP(10)` when "Overcame It" is clicked

### 5. Display Level/XP in UI

- In `ContentView.swift` (near line 123-132, where "Urge Win Count" is displayed)
- Add level display (e.g., "Level 5") and XP progress bar showing current XP / XP needed for next level
- Format: "Level X" with progress bar below showing "XXX / XXX XP"

### 6. Level-Up Notification View

- Create `LevelUpView.swift` with animated celebration
- Show level number, confetti/sparkle animation, and "Level Up!" message
- Present as overlay/sheet when level-up occurs
- Auto-dismiss after 2-3 seconds

### 7. XP Progression Formula

- Use exponential curve: `XP_required = baseXP * (multiplier ^ (level - 1))`
- Base XP: 50, Multiplier: 1.15 (adjustable)
- This ensures levels 1-10 are achievable quickly, 11-20 moderate, 21-30 challenging
- Total XP for level 30: ~8,000-10,000 XP

## Files to Modify

- `nurtra/ContentView.swift` - Add XP display, award XP on timer start
- `nurtra/CravingView.swift` - Award XP on "Overcame It"
- `nurtra/FirestoreManager.swift` - Add XP/level persistence methods
- `nurtra/AuthenticationManager.swift` - Initialize and manage ExperienceManager

## Files to Create

- `nurtra/ExperienceManager.swift` - Core XP/leveling logic
- `nurtra/LevelUpView.swift` - Level-up notification with animation

### To-dos

- [x] Create ExperienceManager.swift with exp/level tracking, exponential progression formula, and Firestore persistence
- [x] Add saveUserExp and fetchUserExp methods to FirestoreManager
- [x] Make timer display clickable to award exp and add level/exp UI display
- [x] Add 10 exp reward when user clicks 'Overcame It' button
- [x] Initialize ExperienceManager in nurtraApp and inject as environment object