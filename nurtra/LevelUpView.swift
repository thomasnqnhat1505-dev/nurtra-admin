//
//  LevelUpView.swift
//  Nurtra V2
//
//  Created by AI Assistant on 11/20/25.
//

import SwiftUI
import UIKit

struct LevelUpView: View {
    let level: Int
    @Binding var isPresented: Bool
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0.0
    @State private var rotation: Double = -180
    @State private var confettiOffset: CGFloat = -100
    
    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture {
                    dismissWithAnimation()
                }
            
            VStack(spacing: 30) {
                // Confetti/Sparkles at the top
                HStack(spacing: 20) {
                    ForEach(0..<5) { index in
                        Image(systemName: "star.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.yellow)
                            .rotationEffect(.degrees(rotation + Double(index * 30)))
                            .offset(y: confettiOffset)
                    }
                }
                
                // "LEVEL UP!" text
                Text("LEVEL UP!")
                    .font(.system(size: 40, weight: .black, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            gradient: Gradient(colors: [.yellow, .orange]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .scaleEffect(scale)
                    .opacity(opacity)
                
                // Level number with star
                HStack(spacing: 12) {
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 50))
                        .foregroundStyle(
                            LinearGradient(
                                gradient: Gradient(colors: [.yellow, .orange]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    
                    Text("\(level)")
                        .font(.system(size: 80, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
                .scaleEffect(scale)
                .opacity(opacity)
                .shadow(color: .yellow.opacity(0.5), radius: 20, x: 0, y: 0)
                
                // Congratulations message
                Text("You're getting stronger! 💪")
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .opacity(opacity)
                
                // Tap to dismiss hint
                Text("Tap anywhere to continue")
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundColor(.white.opacity(0.6))
                    .opacity(opacity)
                    .padding(.top, 20)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.purple.opacity(0.3),
                                Color.blue.opacity(0.3)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 30, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [.yellow, .orange]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 3
                            )
                    )
                    .shadow(color: .yellow.opacity(0.3), radius: 30, x: 0, y: 0)
            )
            .scaleEffect(scale)
        }
        .onAppear {
            animateEntrance()
            triggerHapticFeedback()
            
            // Auto-dismiss after 3 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                dismissWithAnimation()
            }
        }
    }
    
    private func animateEntrance() {
        // Animate the main content
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7, blendDuration: 0)) {
            scale = 1.0
            opacity = 1.0
            rotation = 0
        }
        
        // Animate confetti with delay
        withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
            confettiOffset = 0
        }
        
        // Continuous rotation for confetti
        withAnimation(.linear(duration: 3.0).repeatForever(autoreverses: false)) {
            rotation = 360
        }
    }
    
    private func dismissWithAnimation() {
        withAnimation(.easeInOut(duration: 0.3)) {
            scale = 0.5
            opacity = 0.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            isPresented = false
        }
    }
    
    private func triggerHapticFeedback() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        
        // Initial success notification haptic
        generator.notificationOccurred(.success)
        
        // Add additional impact feedbacks to extend vibration to ~0.5 seconds
        let impactGenerator = UIImpactFeedbackGenerator(style: .heavy)
        impactGenerator.prepare()
        
        // Trigger additional haptics at intervals to create ~0.5 second vibration
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            impactGenerator.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            impactGenerator.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            impactGenerator.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            impactGenerator.impactOccurred()
        }
    }
}

#Preview {
    LevelUpView(level: 5, isPresented: .constant(true))
}

