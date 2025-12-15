//
//  DailyTasksView.swift
//  nurtra
//
//  Created by AI Assistant on 11/26/25.
//

import SwiftUI

struct DailyTasksView: View {
    @State private var selectedLesson: Lesson?
    @State private var showingStory = false
    @State private var selectedQuiz: Quiz?
    @State private var showingQuiz = false
    
    private let allLessons = LessonData.allLessons
    private let allQuizzes = QuizData.allQuizzes
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.blue)
                    
                    Text("Daily Tasks")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text("Complete lessons to understand and overcome binge eating")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                }
                .padding(.top, 20)
                
                // All lessons without chapter dividers
                VStack(spacing: 12) {
                    ForEach(Array(allLessons.enumerated()), id: \.element.id) { index, lesson in
                        LessonCard(lesson: lesson) {
                            selectedLesson = lesson
                            showingStory = true
                        }
                        
                        // Show quiz after every 3 lessons, and after the final lesson if it doesn't form a multiple of 3
                        if shouldShowQuiz(afterLessonIndex: index) {
                            let quizIndex = getQuizIndex(forLessonIndex: index)
                            if quizIndex < allQuizzes.count {
                                QuizCard(quiz: allQuizzes[quizIndex]) {
                                    selectedQuiz = allQuizzes[quizIndex]
                                    showingQuiz = true
                                }
                            }
                        }
                    }
                }
                
                Spacer(minLength: 40)
            }
        }
        .navigationTitle("Daily Tasks")
        .navigationBarTitleDisplayMode(.large)
        .fullScreenCover(isPresented: $showingStory) {
            if let lesson = selectedLesson {
                StoryView(slides: lesson.slides)
            }
        }
        .fullScreenCover(isPresented: $showingQuiz) {
            if let quiz = selectedQuiz {
                QuizView(quiz: quiz)
            }
        }
    }
    
    // Helper function to determine if a quiz should be shown after a lesson
    private func shouldShowQuiz(afterLessonIndex index: Int) -> Bool {
        let lessonNumber = index + 1
        // Show quiz after every 3 lessons (3, 6, 9, etc.)
        if lessonNumber % 3 == 0 {
            return true
        }
        // Show quiz after the final lesson if it doesn't form a multiple of 3
        if index == allLessons.count - 1 && lessonNumber % 3 != 0 {
            return true
        }
        return false
    }
    
    // Helper function to get the quiz index for a given lesson index
    private func getQuizIndex(forLessonIndex index: Int) -> Int {
        let lessonNumber = index + 1
        // Quiz index is (lessonNumber / 3) - 1, but we need to handle the final lesson case
        if index == allLessons.count - 1 && lessonNumber % 3 != 0 {
            // Final quiz
            return (lessonNumber / 3)
        }
        return (lessonNumber / 3) - 1
    }
}

// Lesson Card Component
struct LessonCard: View {
    let lesson: Lesson
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Icon
                ZStack {
                    Circle()
                        .fill(LinearGradient(
                            gradient: Gradient(colors: lesson.gradientColors),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: lesson.iconName)
                        .font(.title2)
                        .foregroundColor(.white)
                }
                
                // Content
                VStack(alignment: .leading, spacing: 4) {
                    Text(lesson.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.leading)
                    
                    Text(lesson.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock.fill")
                            .font(.caption)
                            .foregroundColor(.blue)
                        Text(lesson.duration)
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
                
                Spacer()
                
                // Arrow
                Image(systemName: "chevron.right")
                    .font(.title3)
                    .foregroundColor(.blue)
            }
            .padding(16)
            .background(Color(.systemGray6))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.horizontal, 20)
    }
}

// Quiz Card Component
struct QuizCard: View {
    let quiz: Quiz
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 16) {
                HStack(spacing: 16) {
                    // Icon
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(
                                gradient: Gradient(colors: quiz.gradientColors),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: quiz.iconName)
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    
                    // Content
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 6) {
                            Image(systemName: "star.fill")
                                .font(.caption)
                                .foregroundColor(.yellow)
                            Text("QUIZ")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.yellow)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(Color.yellow.opacity(0.2))
                        )
                        
                        Text(quiz.title)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.leading)
                        
                        Text(quiz.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.leading)
                            .lineLimit(2)
                        
                        HStack(spacing: 4) {
                            Image(systemName: "questionmark.circle.fill")
                                .font(.caption)
                                .foregroundColor(.green)
                            Text("\(quiz.questions.count) questions")
                                .font(.caption)
                                .foregroundColor(.green)
                        }
                    }
                    
                    Spacer()
                    
                    // Arrow
                    Image(systemName: "chevron.right")
                        .font(.title3)
                        .foregroundColor(.green)
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.green.opacity(0.05))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.green, lineWidth: 2)
            )
            .shadow(color: .green.opacity(0.2), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        DailyTasksView()
    }
}
