//
//  QuizView.swift
//  nurtra
//
//  Created by AI Assistant on 11/26/25.
//

import SwiftUI

struct QuizView: View {
    let quiz: Quiz
    @Environment(\.dismiss) private var dismiss
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswerIndex: Int?
    @State private var showingFeedback = false
    @State private var correctAnswers = 0
    @State private var showingResults = false
    
    private var currentQuestion: QuizQuestion {
        quiz.questions[currentQuestionIndex]
    }
    
    private var isCorrect: Bool {
        selectedAnswerIndex == currentQuestion.correctAnswerIndex
    }
    
    var body: some View {
        ZStack {
            // Background
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Top bar with progress and close button
                HStack {
                    // Progress bar
                    HStack(spacing: 4) {
                        ForEach(0..<quiz.questions.count, id: \.self) { index in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(index <= currentQuestionIndex ? Color.green : Color.gray.opacity(0.3))
                                .frame(height: 4)
                        }
                    }
                    .padding(.leading, 16)
                    
                    // Close button
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title3)
                            .foregroundColor(.gray)
                            .padding(8)
                    }
                    .padding(.trailing, 8)
                }
                .padding(.top, 8)
                .padding(.bottom, 16)
                
                if !showingResults {
                    // Question content
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            // Question number and text
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Question \(currentQuestionIndex + 1) of \(quiz.questions.count)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                
                                Text(currentQuestion.question)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.primary)
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                            
                            // Answer options
                            VStack(spacing: 12) {
                                ForEach(Array(currentQuestion.options.enumerated()), id: \.offset) { index, option in
                                    AnswerButton(
                                        text: option,
                                        isSelected: selectedAnswerIndex == index,
                                        isCorrect: showingFeedback && index == currentQuestion.correctAnswerIndex,
                                        isWrong: showingFeedback && selectedAnswerIndex == index && !isCorrect,
                                        isDisabled: showingFeedback
                                    ) {
                                        if !showingFeedback {
                                            selectedAnswerIndex = index
                                            checkAnswer()
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                    
                    Spacer()
                    
                    // Feedback panel (Duolingo style)
                    if showingFeedback {
                        FeedbackPanel(
                            isCorrect: isCorrect,
                            explanation: currentQuestion.explanation,
                            onContinue: nextQuestion
                        )
                        .transition(.move(edge: .bottom))
                    }
                } else {
                    // Results screen
                    ResultsView(
                        correctAnswers: correctAnswers,
                        totalQuestions: quiz.questions.count,
                        onClose: { dismiss() }
                    )
                }
            }
        }
    }
    
    private func checkAnswer() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            showingFeedback = true
        }
        
        if isCorrect {
            correctAnswers += 1
            // Haptic feedback for correct answer
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        } else {
            // Haptic feedback for wrong answer
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
        }
    }
    
    private func nextQuestion() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            showingFeedback = false
            selectedAnswerIndex = nil
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            if currentQuestionIndex < quiz.questions.count - 1 {
                withAnimation {
                    currentQuestionIndex += 1
                }
            } else {
                withAnimation {
                    showingResults = true
                }
            }
        }
    }
}

// Answer Button Component
struct AnswerButton: View {
    let text: String
    let isSelected: Bool
    let isCorrect: Bool
    let isWrong: Bool
    let isDisabled: Bool
    let action: () -> Void
    
    var backgroundColor: Color {
        if isCorrect {
            return Color.green.opacity(0.2)
        } else if isWrong {
            return Color.red.opacity(0.2)
        } else if isSelected {
            return Color.blue.opacity(0.1)
        } else {
            return Color(.systemGray6)
        }
    }
    
    var borderColor: Color {
        if isCorrect {
            return Color.green
        } else if isWrong {
            return Color.red
        } else if isSelected {
            return Color.blue
        } else {
            return Color.gray.opacity(0.3)
        }
    }
    
    var icon: String? {
        if isCorrect {
            return "checkmark.circle.fill"
        } else if isWrong {
            return "xmark.circle.fill"
        }
        return nil
    }
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(text)
                    .font(.body)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                if let iconName = icon {
                    Image(systemName: iconName)
                        .font(.title3)
                        .foregroundColor(isCorrect ? .green : .red)
                }
            }
            .padding(16)
            .background(backgroundColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isDisabled)
    }
}

// Feedback Panel (Duolingo style)
struct FeedbackPanel: View {
    let isCorrect: Bool
    let explanation: String
    let onContinue: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // Feedback header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                        
                        Text(isCorrect ? "Correct!" : "Incorrect")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    
                    Text(explanation)
                        .font(.body)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                Spacer()
            }
            .padding(20)
            .background(isCorrect ? Color.green : Color.red)
            
            // Continue button
            Button(action: onContinue) {
                Text("CONTINUE")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(16)
                    .background(isCorrect ? Color.green.opacity(0.8) : Color.red.opacity(0.8))
                    .cornerRadius(12)
            }
            .padding(20)
            .background(Color(.systemBackground))
        }
    }
}

// Results View
struct ResultsView: View {
    let correctAnswers: Int
    let totalQuestions: Int
    let onClose: () -> Void
    
    private var percentage: Int {
        Int((Double(correctAnswers) / Double(totalQuestions)) * 100)
    }
    
    private var message: String {
        switch percentage {
        case 90...100:
            return "Outstanding! 🎉"
        case 70..<90:
            return "Great job! 👏"
        case 50..<70:
            return "Good effort! 💪"
        default:
            return "Keep learning! 📚"
        }
    }
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Trophy or icon
            Image(systemName: percentage >= 70 ? "trophy.fill" : "star.fill")
                .font(.system(size: 80))
                .foregroundColor(percentage >= 70 ? .yellow : .blue)
            
            // Message
            Text(message)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            // Score
            VStack(spacing: 8) {
                Text("\(correctAnswers) / \(totalQuestions)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.primary)
                
                Text("\(percentage)% correct")
                    .font(.title3)
                    .foregroundColor(.secondary)
            }
            
            // Encouragement
            Text(percentage >= 70 ? "You're making great progress in understanding binge eating!" : "Review the lessons and try again to deepen your understanding.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
            
            // Close button
            Button(action: onClose) {
                Text("CONTINUE")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(16)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
    }
}

#Preview {
    QuizView(quiz: QuizData.quiz1)
}

