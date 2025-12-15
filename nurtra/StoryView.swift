//
//  StoryView.swift
//  nurtra
//
//  Created by AI Assistant on 11/26/25.
//

import SwiftUI

struct StorySlide {
    let title: String
    let content: String
    let backgroundColor: Color
    let icon: String
}

struct StoryView: View {
    let slides: [StorySlide]
    @State private var currentSlide = 0
    @State private var progress: [Double]
    @Environment(\.dismiss) private var dismiss
    @State private var timer: Timer?
    @State private var dragOffset: CGFloat = 0
    @State private var isDragging = false
    
    init(slides: [StorySlide]) {
        self.slides = slides
        self._progress = State(initialValue: Array(repeating: 0.0, count: slides.count))
    }
    
    var body: some View {
        ZStack {
            // Background
            slides[currentSlide].backgroundColor
                .ignoresSafeArea()
                .opacity(isDragging ? max(0.3, 1 - abs(dragOffset) / 400.0) : 1)
            
            VStack(spacing: 0) {
                // Progress bars at top (Instagram style)
                HStack(spacing: 4) {
                    ForEach(0..<slides.count, id: \.self) { index in
                        ProgressView(value: progress[index])
                            .progressViewStyle(LinearProgressViewStyle(tint: .white))
                            .scaleEffect(x: 1, y: 2, anchor: .center)
                            .opacity(0.8)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                
                // Close button
                HStack {
                    Spacer()
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .padding(.trailing, 16)
                    .padding(.top, 8)
                }
                
                Spacer()
                
                // Story content
                VStack(spacing: 24) {
                    // Icon
                    Image(systemName: slides[currentSlide].icon)
                        .font(.system(size: 80))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                    
                    // Title
                    Text(slides[currentSlide].title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                        .padding(.horizontal, 32)
                    
                    // Content
                    Text(slides[currentSlide].content)
                        .font(.title3)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                        .padding(.horizontal, 32)
                }
                
                Spacer()
                
                // Slide indicator dots
                HStack(spacing: 8) {
                    ForEach(0..<slides.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentSlide ? Color.white : Color.white.opacity(0.5))
                            .frame(width: 8, height: 8)
                    }
                }
                .padding(.bottom, 40)
            }
            .offset(y: dragOffset)
            .scaleEffect(isDragging ? max(0.8, 1 - abs(dragOffset) / 1000.0) : 1)
            
            // Invisible tap areas for navigation
            HStack(spacing: 0) {
                // Left tap area (go back)
                Rectangle()
                    .fill(Color.clear)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        goToPreviousSlide()
                    }
                
                // Right tap area (go forward)
                Rectangle()
                    .fill(Color.clear)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        goToNextSlide()
                    }
            }
        }
        .onAppear {
            startProgress()
        }
        .onDisappear {
            stopProgress()
        }
        .statusBarHidden()
        .gesture(
            DragGesture()
                .onChanged { value in
                    // Handle vertical drag for dismissal
                    if abs(value.translation.height) > abs(value.translation.width) {
                        isDragging = true
                        dragOffset = value.translation.height
                        
                        // Pause the timer while dragging
                        stopProgress()
                    }
                }
                .onEnded { value in
                    let verticalDrag = value.translation.height
                    let horizontalDrag = value.translation.width
                    
                    // Check if it's primarily a vertical drag
                    if abs(verticalDrag) > abs(horizontalDrag) {
                        // Vertical drag - check for dismissal
                        if verticalDrag > 150 {
                            // Swipe down to dismiss
                            withAnimation(.easeOut(duration: 0.3)) {
                                dragOffset = UIScreen.main.bounds.height
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                dismiss()
                            }
                        } else {
                            // Snap back to original position
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                dragOffset = 0
                                isDragging = false
                            }
                            // Resume progress after snapping back
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                                if !isDragging {
                                    startProgress()
                                }
                            }
                        }
                    } else {
                        // Horizontal drag - navigate slides
                        isDragging = false
                        dragOffset = 0
                        
                        if horizontalDrag > 50 {
                            // Swipe right - go to previous slide
                            goToPreviousSlide()
                        } else if horizontalDrag < -50 {
                            // Swipe left - go to next slide
                            goToNextSlide()
                        } else {
                            // Resume progress if no navigation occurred
                            startProgress()
                        }
                    }
                }
        )
    }
    
    private func startProgress() {
        // Reset current slide progress
        progress[currentSlide] = 0.0
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if progress[currentSlide] < 1.0 {
                progress[currentSlide] += 0.02 // 5 seconds per slide (0.02 * 50 = 1.0)
            } else {
                goToNextSlide()
            }
        }
    }
    
    private func stopProgress() {
        timer?.invalidate()
        timer = nil
    }
    
    private func goToNextSlide() {
        stopProgress()
        
        withAnimation(.easeInOut(duration: 0.3)) {
            if currentSlide < slides.count - 1 {
                progress[currentSlide] = 1.0
                currentSlide += 1
                startProgress()
            } else {
                // End of story
                dismiss()
            }
        }
    }
    
    private func goToPreviousSlide() {
        stopProgress()
        
        withAnimation(.easeInOut(duration: 0.3)) {
            if currentSlide > 0 {
                progress[currentSlide] = 0.0
                currentSlide -= 1
                progress[currentSlide] = 0.0
                startProgress()
            }
        }
    }
}

#Preview {
    StoryView(slides: [
        StorySlide(
            title: "Healthy Eating Basics",
            content: "Start your journey with simple, nutritious choices that fuel your body and mind.",
            backgroundColor: Color.green,
            icon: "leaf.fill"
        ),
        StorySlide(
            title: "Portion Control",
            content: "Use your hand as a guide: palm-sized protein, fist-sized vegetables, cupped-hand carbs.",
            backgroundColor: Color.blue,
            icon: "hand.raised.fill"
        ),
        StorySlide(
            title: "Stay Hydrated",
            content: "Drink water throughout the day. Sometimes thirst disguises itself as hunger.",
            backgroundColor: Color.cyan,
            icon: "drop.fill"
        ),
        StorySlide(
            title: "Mindful Eating",
            content: "Eat slowly, savor each bite, and listen to your body's hunger and fullness cues.",
            backgroundColor: Color.purple,
            icon: "heart.fill"
        )
    ])
}
