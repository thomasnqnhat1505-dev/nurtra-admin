//
//  OnboardingSurveyView.swift
//  Nurtra V2
//
//  Created by AI Assistant on 10/28/25.
//

import SwiftUI

struct OnboardingSurveyView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @StateObject private var firestoreManager = FirestoreManager()
    @State private var step: Int = 0
    @State private var previousStep: Int = 0
    @State private var isLoading = false
    @State private var surveySubmitted = false
    @State private var showPersonalizationLoading = false
    @State private var personalizationProgress: Double = 0.0
    @State private var personalizationCompleted: Int = 0
    @State private var personalizationTotal: Int = 10
    @State private var showSignOutConfirmation = false
    @State private var analyzingProgress: Double = 0.0
    @State private var showAnalyzingResults = false
    @State private var personalizationSkipped = false
    
    // Focus for text fields
    private enum FocusedField: Hashable {
        case bingeFrequencyOther
        case habitsChangeOther
        case firstStartOther
        case controlEatingOther
        case hideEatingOther
        case feelAfterBingeOther
        case avoidSocialOther
        case emotionsPrecedeOther
        case foodsEnvironmentsOther
        case moodConnectionOther
        case thinkingAboutFoodOther
        case compensationMethodsOther
        case healthProblemsOther
        case spendingExcessiveOther
    }
    @FocusState private var focusedField: FocusedField?
    
    // Step 1: How often do you binge?
    private let bingeFrequencyOptions = ["Daily 🔁", "Several times a week 📆", "Weekly 📅", "Bi-weekly 🗓️", "Monthly 🌙", "Occasionally 🌤️"]
    @State private var selectedBingeFrequency: Set<String> = []
    @State private var bingeFrequencyOtherText: String = ""
    
    // Step 2: Have your binging habits gotten better or worse?
    private let habitsChangeOptions = ["Much better 📈", "Somewhat better ↗️", "About the same ➡️", "Somewhat worse ↘️", "Much worse 📉", "It varies 🔄"]
    @State private var selectedHabitsChange: Set<String> = []
    @State private var habitsChangeOtherText: String = ""
    
    // Step 3: When did you first start binge eating?
    private let firstStartOptions = ["Within the last month 📅", "1-6 months ago 📆", "6 months to 1 year ago 🗓️", "1-2 years ago 📊", "2-5 years ago 📈", "More than 5 years ago ⏳"]
    @State private var selectedFirstStart: Set<String> = []
    @State private var firstStartOtherText: String = ""
    
    // Step 4: Do you often feel like you can't stop eating or control what or how much you're eating?
    private let controlEatingOptions = ["Always 😰", "Often 😟", "Sometimes 😐", "Rarely 😐", "Never 😊"]
    @State private var selectedControlEating: Set<String> = []
    @State private var controlEatingOtherText: String = ""
    
    // Step 5: Do you ever hide your eating from others or eat in secret?
    private let hideEatingOptions = ["Always 😰", "Often 😟", "Sometimes 😐", "Rarely 😐", "Never 😊"]
    @State private var selectedHideEating: Set<String> = []
    @State private var hideEatingOtherText: String = ""
    
    // Step 6: How do you feel after a binge (e.g., shame, guilt, disgust)?
    private let feelAfterBingeOptions = ["Shame 😔", "Guilt 😞", "Disgust 😖", "Regret 😢", "Anxiety 😰", "Numbness 😐", "Relief 😌"]
    @State private var selectedFeelAfterBinge: Set<String> = []
    @State private var feelAfterBingeOtherText: String = ""
    
    // Step 7: Do you avoid social situations, certain activities, or people, because of your eating habits?
    private let avoidSocialOptions = ["Always 😰", "Often 😟", "Sometimes 😐", "Rarely 😐", "Never 😊"]
    @State private var selectedAvoidSocial: Set<String> = []
    @State private var avoidSocialOtherText: String = ""
    
    // Step 8: What emotions or situations usually precede a binge episode? (e.g., stress, loneliness, boredom, sadness)?
    private let emotionsPrecedeOptions = ["Stress 😫", "Loneliness 😔", "Boredom 😐", "Sadness 😢", "Anxiety 😰", "Anger 😡", "Happiness/celebration 🎉", "Tiredness 😴"]
    @State private var selectedEmotionsPrecede: Set<String> = []
    @State private var emotionsPrecedeOtherText: String = ""
    
    // Step 9: Are there particular foods or environments that trigger your binge eating?
    private let foodsEnvironmentsOptions = ["Specific foods (sweets, carbs, etc.) 🍰", "Fast food restaurants 🍔", "Grocery stores 🛒", "Home alone 🏠", "Work/school 🏢", "Social events 🎉", "Late at night 🌙"]
    @State private var selectedFoodsEnvironments: Set<String> = []
    @State private var foodsEnvironmentsOtherText: String = ""
    
    // Step 10: Have you noticed any connection between your mood and your eating habits?
    private let moodConnectionOptions = ["Strong connection 🔗", "Moderate connection ↔️", "Some connection ➡️", "Little connection ⚡", "No connection ❌"]
    @State private var selectedMoodConnection: Set<String> = []
    @State private var moodConnectionOtherText: String = ""
    
    // Step 11: Are you often thinking about food, dieting, or your body image?
    private let thinkingAboutFoodOptions = ["Constantly 😰", "Very often 😟", "Often 😐", "Sometimes 😐", "Rarely 😊"]
    @State private var selectedThinkingAboutFood: Set<String> = []
    @State private var thinkingAboutFoodOtherText: String = ""
    
    // Step 12: Have you used methods to compensate for binge eating, such as vomiting, excessive exercise, or laxatives?
    private let compensationMethodsOptions = ["Vomiting/purging 🤮", "Excessive exercise 🏃‍♀️", "Laxatives 💊", "Fasting/dieting 🍽️", "Restricting food 🚫", "None of these ❌"]
    @State private var selectedCompensationMethods: Set<String> = []
    @State private var compensationMethodsOtherText: String = ""
    
    // Step 13: Have you noticed any health problems related to your eating (e.g., digestive issues, high blood pressure, fatigue)?
    private let healthProblemsOptions = ["Overweight⚖️", "Digestive issues 🤢", "High blood pressure 🩺", "Fatigue 😴", "Sleep problems 😴", "Joint pain 🦴", "Diabetes concerns 🩺", "Heart problems ❤️", "None 🟢"]
    @State private var selectedHealthProblems: Set<String> = []
    @State private var healthProblemsOtherText: String = ""
    
    // Step 14: Are you spending excessively on binging?
    private let spendingExcessiveOptions = ["Yes, very much 💸", "Yes, somewhat 💰", "Sometimes 💵", "Rarely 💴", "Not at all 💳"]
    @State private var selectedSpendingExcessive: Set<String> = []
    @State private var spendingExcessiveOtherText: String = ""
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(titleForStep(step))
                            .font(.title2)
                            .fontWeight(.semibold)
                        ProgressView(value: Double(step + 1), total: 24)
                    }
                    
                    Spacer()
                    
                    Menu {
                        if step >= 16 && step <= 21 {
                            Button(action: {
                                personalizationSkipped = true
                                Task {
                                    await submitSurvey()
                                }
                            }) {
                                Label("Skip Personalization", systemImage: "forward.fill")
                            }
                            .disabled(isLoading)
                        }
                        
                        Button(role: .destructive, action: {
                            showSignOutConfirmation = true
                        }) {
                            Label("Sign Out", systemImage: "arrow.right.square")
                        }
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.title3)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                .contentShape(Rectangle())
                .onTapGesture { dismissKeyboard() }
                
                // Content
                TabView(selection: $step) {
                surveySlide(
                    prompt: "How often do you binge?",
                    options: bingeFrequencyOptions,
                    selections: $selectedBingeFrequency,
                    otherText: $bingeFrequencyOtherText,
                    focus: .bingeFrequencyOther
                )
                .tag(0)
                
                surveySlide(
                    prompt: "Have your binging habits gotten better or worse?",
                    options: habitsChangeOptions,
                    selections: $selectedHabitsChange,
                    otherText: $habitsChangeOtherText,
                    focus: .habitsChangeOther
                )
                .tag(1)
                
                surveySlide(
                    prompt: "When did you first start binge eating?",
                    options: firstStartOptions,
                    selections: $selectedFirstStart,
                    otherText: $firstStartOtherText,
                    focus: .firstStartOther
                )
                .tag(2)
                
                surveySlide(
                    prompt: "Do you often feel like you can't stop eating or control what or how much you're eating?",
                    options: controlEatingOptions,
                    selections: $selectedControlEating,
                    otherText: $controlEatingOtherText,
                    focus: .controlEatingOther
                )
                .tag(3)
                
                surveySlide(
                    prompt: "Do you ever hide your eating from others or eat in secret?",
                    options: hideEatingOptions,
                    selections: $selectedHideEating,
                    otherText: $hideEatingOtherText,
                    focus: .hideEatingOther
                )
                .tag(4)
                
                surveySlide(
                    prompt: "How do you feel after a binge (e.g., shame, guilt, disgust)?",
                    options: feelAfterBingeOptions,
                    selections: $selectedFeelAfterBinge,
                    otherText: $feelAfterBingeOtherText,
                    focus: .feelAfterBingeOther
                )
                .tag(5)
                
                surveySlide(
                    prompt: "Do you avoid social situations, certain activities, or people, because of your eating habits?",
                    options: avoidSocialOptions,
                    selections: $selectedAvoidSocial,
                    otherText: $avoidSocialOtherText,
                    focus: .avoidSocialOther
                )
                .tag(6)
                
                surveySlide(
                    prompt: "What emotions or situations usually precede a binge episode? (e.g., stress, loneliness, boredom, sadness)?",
                    options: emotionsPrecedeOptions,
                    selections: $selectedEmotionsPrecede,
                    otherText: $emotionsPrecedeOtherText,
                    focus: .emotionsPrecedeOther
                )
                .tag(7)
                
                surveySlide(
                    prompt: "Are there particular foods or environments that trigger your binge eating?",
                    options: foodsEnvironmentsOptions,
                    selections: $selectedFoodsEnvironments,
                    otherText: $foodsEnvironmentsOtherText,
                    focus: .foodsEnvironmentsOther
                )
                .tag(8)
                
                surveySlide(
                    prompt: "Have you noticed any connection between your mood and your eating habits?",
                    options: moodConnectionOptions,
                    selections: $selectedMoodConnection,
                    otherText: $moodConnectionOtherText,
                    focus: .moodConnectionOther
                )
                .tag(9)
                
                surveySlide(
                    prompt: "Are you often thinking about food, dieting, or your body image?",
                    options: thinkingAboutFoodOptions,
                    selections: $selectedThinkingAboutFood,
                    otherText: $thinkingAboutFoodOtherText,
                    focus: .thinkingAboutFoodOther
                )
                .tag(10)
                
                surveySlide(
                    prompt: "Have you used methods to compensate for binge eating, such as vomiting, excessive exercise, or laxatives?",
                    options: compensationMethodsOptions,
                    selections: $selectedCompensationMethods,
                    otherText: $compensationMethodsOtherText,
                    focus: .compensationMethodsOther
                )
                .tag(11)
                
                surveySlide(
                    prompt: "Have you noticed any health problems related to your eating (e.g., digestive issues, high blood pressure, fatigue)?",
                    options: healthProblemsOptions,
                    selections: $selectedHealthProblems,
                    otherText: $healthProblemsOtherText,
                    focus: .healthProblemsOther
                )
                .tag(12)
                
                surveySlide(
                    prompt: "Are you spending excessively on binging?",
                    options: spendingExcessiveOptions,
                    selections: $selectedSpendingExcessive,
                    otherText: $spendingExcessiveOtherText,
                    focus: .spendingExcessiveOther
                )
                .tag(13)
                
                // Step 14: Analyzing results loading screen
                analyzingResultsView()
                    .tag(14)
                
                // Step 15: Results chart screen
                resultsChartView()
                    .tag(15)
                
                // Step 16: Recovery is possible
                informationalSlide1()
                    .tag(16)
                
                // Step 17: What Nurtra is
                informationalSlide2()
                    .tag(17)
                
                // Step 18: How it's effective
                informationalSlide3()
                    .tag(18)
                
                // Step 19: Value provided
                informationalSlide4()
                    .tag(19)
                
                // Step 20: Mission/designers
                informationalSlide5()
                    .tag(20)
                
                // Step 21: Personalization loading screen
                PersonalizationLoadingView(
                    progress: personalizationProgress,
                    completedCount: personalizationCompleted,
                    totalCount: personalizationTotal
                )
                .tag(21)
                
                // Step 22: Explanation screen about Block Apps
                blockAppsExplanationView()
                    .tag(22)
                
                // Step 23: Block Apps View
                BlockAppsView()
                    .tag(23)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .disabled(step == 14 || step == 21) // Disable swiping during loading screens
            .onChange(of: step) { oldValue, newValue in
                // Only validate forward navigation for survey questions (0-13)
                if newValue > oldValue && newValue <= 13 && oldValue <= 13 {
                    // User is trying to move forward - check if previous question was completed
                    if !isQuestionCompleted(step: oldValue) {
                        // Revert to previous step if question wasn't completed
                        withAnimation {
                            step = oldValue
                        }
                    } else {
                        // Update previous step
                        previousStep = oldValue
                    }
                } else {
                    // Update previous step for non-survey steps or backward navigation
                    previousStep = oldValue
                }
            }
            
            // Navigation buttons
            HStack {
                if step > 0 && step != 14 && step != 21 {
                    Button("Back") {
                        dismissKeyboard()
                        withAnimation { step -= 1 }
                    }
                    .buttonStyle(SecondaryCapsuleStyle())
                }
                
                Spacer()
                
                if step < 13 {
                    if isQuestionCompleted(step: step) {
                        Button("Next") {
                            dismissKeyboard()
                            withAnimation { step += 1 }
                        }
                        .buttonStyle(PrimaryCapsuleStyle())
                    }
                } else if step == 13 {
                    if isQuestionCompleted(step: step) {
                        Button(action: {
                            startAnalyzingResults()
                        }) {
                            Text("Continue")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        }
                        .buttonStyle(PrimaryCapsuleStyle())
                    }
                } else if step == 14 {
                    // Analyzing results - no button, auto-advances after 7 seconds
                    EmptyView()
                } else if step == 15 {
                    Button("Continue") {
                        withAnimation { step += 1 }
                    }
                    .buttonStyle(PrimaryCapsuleStyle())
                } else if step >= 16 && step <= 19 {
                    Button("Continue") {
                        withAnimation { step += 1 }
                    }
                    .buttonStyle(PrimaryCapsuleStyle())
                } else if step == 20 {
                    Button(action: {
                        personalizationSkipped = false
                        Task {
                            await startPersonalization()
                        }
                    }) {
                            Text("Continue")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                    }
                    .buttonStyle(PrimaryCapsuleStyle())
                    .disabled(isLoading)
                } else if step == 21 {
                    // Personalization loading - no button, auto-advances after completion
                    EmptyView()
                } else if step == 22 {
                    Button("Continue") {
                        withAnimation { step += 1 }
                    }
                    .buttonStyle(PrimaryCapsuleStyle())
                } else if step == 23 {
                    Button(action: {
                        // Mark onboarding as complete
                        authManager.markOnboardingComplete()
                        // Immediately mark first binge survey as complete (local state)
                        // This ensures the flag is set regardless of any other operations
                        authManager.markFirstBingeSurveyComplete()
                        print("✅ [OnboardingSurveyView] Complete Setup clicked - marked first binge survey as complete (local)")
                        
                        // Save to Firestore in the background (non-blocking)
                        Task {
                            do {
                                try await firestoreManager.markFirstBingeSurveyCompleted()
                                print("✅ [OnboardingSurveyView] First binge survey marked as complete in Firestore")
                            } catch {
                                print("⚠️ [OnboardingSurveyView] Failed to save first binge survey status to Firestore: \(error.localizedDescription)")
                                // Local state is already set, so the app will continue to work
                            }
                        }
                    }) {
                        Text("Complete Setup")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                    }
                    .buttonStyle(PrimaryCapsuleStyle())
                }
            }
            .padding()
            .contentShape(Rectangle())
            .onTapGesture { dismissKeyboard() }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Welcome to Nurtra")
        .alert("Sign Out", isPresented: $showSignOutConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Sign Out", role: .destructive) {
                do {
                    try authManager.signOut()
                } catch {
                    print("Sign out error: \(error)")
                }
            }
        } message: {
            Text("Are you sure you want to sign out? You can sign in again later to continue the survey.")
        }
    }
    
    private func titleForStep(_ step: Int) -> String {
        switch step {
        case 0: return "Understanding Your Patterns"
        case 1: return "Your Journey"
        case 2: return "Your History"
        case 3: return "Your Experience"
        case 4: return "Your Behaviors"
        case 5: return "Your Feelings"
        case 6: return "Your Social Life"
        case 7: return "Your Triggers"
        case 8: return "Your Triggers"
        case 9: return "Your Patterns"
        case 10: return "Your Thoughts"
        case 11: return "Your Behaviors"
        case 12: return "Your Health"
        case 13: return "Your Finances"
        case 14: return "Analyzing Results"
        case 15: return "Your Results"
        case 16: return "Recovery is Possible"
        case 17: return "What is Nurtra"
        case 18: return "How It Works"
        case 19: return "Your Journey"
        case 20: return "Our Mission"
        case 21: return "Personalizing"
        case 22: return "App Blocking Setup"
        case 23: return "Select Apps to Block"
        default: return "Welcome"
        }
    }
    
    @ViewBuilder
    private func surveySlide(
        prompt: String,
        options: [String],
        selections: Binding<Set<String>>,
        otherText: Binding<String>,
        focus: FocusedField
    ) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(prompt)
                    .font(.headline)
                
                // Vertical full-width option rows
                VStack(spacing: 10) {
                    ForEach(options, id: \.self) { option in
                        let isSelected = selections.wrappedValue.contains(option)
                        Button {
                            if isSelected {
                                selections.wrappedValue.remove(option)
                            } else {
                                selections.wrappedValue.insert(option)
                            }
                            dismissKeyboard()
                        } label: {
                            HStack {
                                Text(option)
                                    .font(.body)
                                    .foregroundColor(isSelected ? .white : .primary)
                                Spacer()
                                if isSelected {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.white)
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(isSelected ? Color.blue : Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // Other free text as the last full-width row
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Other")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        // Box-styled container for the text field
                        ZStack {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(.systemGray6))
                            TextField("Type here…", text: otherText, axis: .vertical)
                                .textFieldStyle(.plain)
                                .padding(12)
                                .focused($focusedField, equals: focus)
                        }
                        .frame(maxWidth: .infinity)
                        .onTapGesture {
                            focusedField = focus
                        }
                    }
                }
            }
            .padding()
        }
    }
    
    private func dismissKeyboard() {
        focusedField = nil
    }
    
    private func isQuestionCompleted(step: Int) -> Bool {
        // Only validate survey questions (steps 0-13)
        guard step >= 0 && step <= 13 else {
            return true // Non-survey steps are always considered "complete"
        }
        
        switch step {
        case 0:
            return !selectedBingeFrequency.isEmpty || !bingeFrequencyOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 1:
            return !selectedHabitsChange.isEmpty || !habitsChangeOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 2:
            return !selectedFirstStart.isEmpty || !firstStartOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 3:
            return !selectedControlEating.isEmpty || !controlEatingOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 4:
            return !selectedHideEating.isEmpty || !hideEatingOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 5:
            return !selectedFeelAfterBinge.isEmpty || !feelAfterBingeOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 6:
            return !selectedAvoidSocial.isEmpty || !avoidSocialOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 7:
            return !selectedEmotionsPrecede.isEmpty || !emotionsPrecedeOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 8:
            return !selectedFoodsEnvironments.isEmpty || !foodsEnvironmentsOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 9:
            return !selectedMoodConnection.isEmpty || !moodConnectionOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 10:
            return !selectedThinkingAboutFood.isEmpty || !thinkingAboutFoodOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 11:
            return !selectedCompensationMethods.isEmpty || !compensationMethodsOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 12:
            return !selectedHealthProblems.isEmpty || !healthProblemsOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 13:
            return !selectedSpendingExcessive.isEmpty || !spendingExcessiveOtherText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        default:
            return true
        }
    }
    
    private func startAnalyzingResults() {
        dismissKeyboard()
        analyzingProgress = 0.0
        withAnimation {
            step = 14
        }
        
        // Animate progress bar over 7 seconds
        let duration: TimeInterval = 7.0
        let steps = 100
        let interval = duration / Double(steps)
        
        Task {
            for i in 0...steps {
                await MainActor.run {
                    analyzingProgress = Double(i) / Double(steps)
                }
                try? await Task.sleep(nanoseconds: UInt64(interval * 1_000_000_000))
            }
            
            // After 7 seconds, move to results screen
            await MainActor.run {
                withAnimation {
                    step = 15
                }
            }
        }
    }
    
    private func submitSurvey() async {
        dismissKeyboard()
        isLoading = true
        
        do {
            // Collect all responses
            let responses = OnboardingSurveyResponses(
                bingeFrequency: Array(selectedBingeFrequency) + (bingeFrequencyOtherText.isEmpty ? [] : [bingeFrequencyOtherText]),
                habitsChange: Array(selectedHabitsChange) + (habitsChangeOtherText.isEmpty ? [] : [habitsChangeOtherText]),
                firstStart: Array(selectedFirstStart) + (firstStartOtherText.isEmpty ? [] : [firstStartOtherText]),
                controlEating: Array(selectedControlEating) + (controlEatingOtherText.isEmpty ? [] : [controlEatingOtherText]),
                hideEating: Array(selectedHideEating) + (hideEatingOtherText.isEmpty ? [] : [hideEatingOtherText]),
                feelAfterBinge: Array(selectedFeelAfterBinge) + (feelAfterBingeOtherText.isEmpty ? [] : [feelAfterBingeOtherText]),
                avoidSocial: Array(selectedAvoidSocial) + (avoidSocialOtherText.isEmpty ? [] : [avoidSocialOtherText]),
                emotionsPrecede: Array(selectedEmotionsPrecede) + (emotionsPrecedeOtherText.isEmpty ? [] : [emotionsPrecedeOtherText]),
                foodsEnvironments: Array(selectedFoodsEnvironments) + (foodsEnvironmentsOtherText.isEmpty ? [] : [foodsEnvironmentsOtherText]),
                moodConnection: Array(selectedMoodConnection) + (moodConnectionOtherText.isEmpty ? [] : [moodConnectionOtherText]),
                thinkingAboutFood: Array(selectedThinkingAboutFood) + (thinkingAboutFoodOtherText.isEmpty ? [] : [thinkingAboutFoodOtherText]),
                compensationMethods: Array(selectedCompensationMethods) + (compensationMethodsOtherText.isEmpty ? [] : [compensationMethodsOtherText]),
                healthProblems: Array(selectedHealthProblems) + (healthProblemsOtherText.isEmpty ? [] : [healthProblemsOtherText]),
                spendingExcessive: Array(selectedSpendingExcessive) + (spendingExcessiveOtherText.isEmpty ? [] : [spendingExcessiveOtherText])
            )
            
            // Save to Firestore
            try await firestoreManager.saveOnboardingSurvey(responses: responses)
            
            // Mark as skipped and move to block apps explanation
            personalizationSkipped = true
            surveySubmitted = true
            isLoading = false
            
            withAnimation {
                step = 22
            }
            
        } catch {
            print("Error saving onboarding survey: \(error)")
            // TODO: Show error message to user
            isLoading = false
        }
    }
    
    private func startPersonalization() async {
        dismissKeyboard()
        isLoading = true
        
        // Move to personalization loading screen
        withAnimation {
            step = 21
        }
        
        do {
            // Collect all responses
            let responses = OnboardingSurveyResponses(
                bingeFrequency: Array(selectedBingeFrequency) + (bingeFrequencyOtherText.isEmpty ? [] : [bingeFrequencyOtherText]),
                habitsChange: Array(selectedHabitsChange) + (habitsChangeOtherText.isEmpty ? [] : [habitsChangeOtherText]),
                firstStart: Array(selectedFirstStart) + (firstStartOtherText.isEmpty ? [] : [firstStartOtherText]),
                controlEating: Array(selectedControlEating) + (controlEatingOtherText.isEmpty ? [] : [controlEatingOtherText]),
                hideEating: Array(selectedHideEating) + (hideEatingOtherText.isEmpty ? [] : [hideEatingOtherText]),
                feelAfterBinge: Array(selectedFeelAfterBinge) + (feelAfterBingeOtherText.isEmpty ? [] : [feelAfterBingeOtherText]),
                avoidSocial: Array(selectedAvoidSocial) + (avoidSocialOtherText.isEmpty ? [] : [avoidSocialOtherText]),
                emotionsPrecede: Array(selectedEmotionsPrecede) + (emotionsPrecedeOtherText.isEmpty ? [] : [emotionsPrecedeOtherText]),
                foodsEnvironments: Array(selectedFoodsEnvironments) + (foodsEnvironmentsOtherText.isEmpty ? [] : [foodsEnvironmentsOtherText]),
                moodConnection: Array(selectedMoodConnection) + (moodConnectionOtherText.isEmpty ? [] : [moodConnectionOtherText]),
                thinkingAboutFood: Array(selectedThinkingAboutFood) + (thinkingAboutFoodOtherText.isEmpty ? [] : [thinkingAboutFoodOtherText]),
                compensationMethods: Array(selectedCompensationMethods) + (compensationMethodsOtherText.isEmpty ? [] : [compensationMethodsOtherText]),
                healthProblems: Array(selectedHealthProblems) + (healthProblemsOtherText.isEmpty ? [] : [healthProblemsOtherText]),
                spendingExcessive: Array(selectedSpendingExcessive) + (spendingExcessiveOtherText.isEmpty ? [] : [spendingExcessiveOtherText])
            )
            
            // Save to Firestore
            try await firestoreManager.saveOnboardingSurvey(responses: responses)
            
            // Reset progress
            personalizationProgress = 0.0
            personalizationCompleted = 0
            personalizationTotal = 10
            isLoading = false
            
            // Check if skipped before showing loading screen
            guard !personalizationSkipped else {
                // Already skipped, move directly to app blocking explanation
                surveySubmitted = true
                withAnimation { step = 22 }
                return
            }
            
            // Show personalization loading screen
            withAnimation {
                showPersonalizationLoading = true
            }
            
            // Generate motivational quotes and audio with progress tracking
            let quoteService = QuoteGenerationService(firestoreManager: firestoreManager)
            await quoteService.generateAndSaveQuotes(from: responses) { completed, total in
                Task { @MainActor in
                    // Only update if not skipped
                    if !self.personalizationSkipped {
                        self.personalizationCompleted = completed
                        self.personalizationTotal = total
                        self.personalizationProgress = Double(completed) / Double(total)
                    }
                }
            }
            
            isLoading = false
            
            // Hide loading screen
            withAnimation {
                showPersonalizationLoading = false
            }
            
            // Mark survey as submitted and move to app blocking explanation
            surveySubmitted = true
            withAnimation { step = 22 }
            
        } catch {
            print("Error saving onboarding survey: \(error)")
            // TODO: Show error message to user
            isLoading = false
        }
    }
    
    @ViewBuilder
    private func analyzingResultsView() -> some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Title
            Text("Analyzing results")
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
            
            // Progress Bar Container
            VStack(spacing: 16) {
                // Progress Bar
                ZStack(alignment: .leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray5))
                        .frame(height: 24)
                    
                    // Progress Fill
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.blue,
                                    Color.blue.opacity(0.8)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: max(24, UIScreen.main.bounds.width * 0.7 * analyzingProgress), height: 24)
                        .animation(.easeInOut(duration: 0.1), value: analyzingProgress)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 24)
                .padding(.horizontal, 40)
            }
            
            Spacer()
            
            // Loading Indicator
            ProgressView()
                .scaleEffect(1.5)
                .padding(.bottom, 60)
        }
        .padding()
    }
    
    @ViewBuilder
    private func resultsChartView() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 40)
                
                // Title
                Text("Your Results")
                    .font(.title)
                    .fontWeight(.bold)
                
                // Chart Container
                VStack(spacing: 24) {
                    // Chart Bars
                    HStack(alignment: .bottom, spacing: 40) {
                        // Average person bar
                        VStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.blue.opacity(0.3))
                                .frame(width: 60, height: 80)
                            
                            Text("Average")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        // User's bar (3x height)
                        VStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.blue,
                                            Color.blue.opacity(0.8)
                                        ]),
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: 60, height: 240)
                            
                            Text("You")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 20)
                    
                    // Result Text
                    Text("Your binge eating condition is 64% more severe than the average person")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                .padding(.vertical, 40)
                
                Spacer()
            }
            .padding()
        }
    }
    
    private func skipPersonalization() {
        personalizationSkipped = true
        
        // Hide loading screen and move to next step
        withAnimation {
            showPersonalizationLoading = false
        }
        
        // Mark survey as submitted and move to app blocking explanation
        surveySubmitted = true
        withAnimation { step = 22 }
    }
    
    @ViewBuilder
    private func blockAppsExplanationView() -> some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "shield.checkered")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                    .padding(.top, 40)
                
                Text("App Blocking Feature")
                    .font(.title)
                    .fontWeight(.bold)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text("To help you stay focused on your recovery journey, let's select trigger apps to block them when you're craving.")
                        .font(.body)
                        .foregroundColor(.primary)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "lock.shield.fill")
                                .foregroundColor(.blue)
                                .font(.title3)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("When You're Craving")
                                    .font(.headline)
                                Text("Press the \"I'm Craving!\" button on the home screen to block trigger apps.")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "apps.iphone")
                                .foregroundColor(.green)
                                .font(.title3)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Normal Usage")
                                    .font(.headline)
                                Text("When you're not experiencing a craving, you can use all your apps normally.")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func informationalSlide1() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Icon
                Image(systemName: "heart.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // Title
                Text("Recovery is Possible")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // Content
                Text("Binge eating recovery is possible. With the right support, tools, and commitment, you can overcome binge eating and regain control of your relationship with food.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func informationalSlide2() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Icon
                Image(systemName: "app.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // Title
                Text("What is Nurtra")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // Content
                Text("Nurtra is an app designed to help you overcome binge eating. We provide you with the tools, support, and guidance you need to break free from binge eating patterns and build a healthier relationship with food.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func informationalSlide3() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Icon
                Image(systemName: "figure.run")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // Title
                Text("How It's Effective")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // Content
                Text("Nurtra helps you overcome urges to binge eat in the moment through exercises and techniques. When you feel a craving, the app guides you through proven strategies to resist the urge and make healthier choices.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func informationalSlide4() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Icon
                Image(systemName: "dumbbell.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // Title
                Text("Training Your Mind")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // Content
                Text("Just like training a muscle, Nurtra helps you train your mind to overcome binge urges whenever they arise. With consistent practice, you'll build the mental strength and resilience needed to resist cravings and maintain control.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func informationalSlide5() -> some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer()
                    .frame(height: 60)
                
                // Icon
                Image(systemName: "hands.sparkles.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // Title
                Text("Built by People Who Understand")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // Content
                Text("Nurtra was designed by former binge eaters and clinicians who have been where you are. We understand your struggles because we've experienced them ourselves. Our mission is to provide you with the support and tools you need to overcome binge eating, because we truly care about your recovery.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 40)
                
                // Start the recovery text
                Text("Start the recovery!")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    NavigationStack {
        OnboardingSurveyView()
            .environmentObject(AuthenticationManager())
    }
}
