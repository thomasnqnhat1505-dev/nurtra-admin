//
//  XPProgressBar.swift
//  Nurtra V2
//
//  Created by AI Assistant on 11/20/25.
//

import SwiftUI

struct XPProgressBar: View {
    let progress: Double // 0.0 to 1.0
    @State private var animatedProgress: Double = 0.0
    @State private var isPopping: Bool = false
    @State private var particles: [Particle] = []
    @State private var animationTimer: Timer?
    
    struct Particle: Identifiable {
        let id = UUID()
        var position: CGPoint
        var velocity: CGPoint
        var opacity: Double = 1.0
        var scale: Double = 1.0
        var rotation: Double = 0
        var startTime: Date = Date()
        var maxScale: Double = 1.5
        var popOutDuration: Double = 0.15
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 12)
                
                // Progress
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [.blue, .purple]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geometry.size.width * animatedProgress, height: 12)
                
                // Particle effects with smooth animation
                ForEach(particles) { particle in
                    Image(systemName: "star.fill")
                        .font(.system(size: 16)) // Larger stars for more impact
                        .foregroundColor(.yellow)
                        .opacity(particle.opacity)
                        .scaleEffect(particle.scale)
                        .rotationEffect(.degrees(particle.rotation))
                        .shadow(color: .yellow.opacity(0.6), radius: 4, x: 0, y: 0) // Glow effect
                        .position(particle.position)
                }
            }
            .scaleEffect(isPopping ? 1.1 : 1.0)
            .onChange(of: progress) { oldValue, newValue in
                // Animate progress (slower animation)
                withAnimation(.easeInOut(duration: 1.2)) {
                    animatedProgress = newValue
                }
                
                // Check if bar is filling up (not resetting)
                let isIncreasing = newValue > oldValue
                let isDecreasing = newValue < oldValue
                
                // If bar reached near full capacity, trigger completion effects
                if isIncreasing && newValue >= 0.98 && oldValue < 0.98 {
                    triggerCompletionEffects(geometry: geometry)
                }
                // If bar is increasing but not full yet, show small particles
                else if isIncreasing && newValue < 0.98 {
                    createParticles(at: geometry.size.width * newValue, geometry: geometry)
                }
                // If bar reset (leveled up), also show particles at start
                else if isDecreasing && newValue < 0.3 && oldValue > 0.7 {
                    createParticles(at: geometry.size.width * newValue, geometry: geometry)
                }
            }
        }
        .frame(height: 12)
        .onAppear {
            // Initialize animated progress
            animatedProgress = progress
            startAnimationTimer()
        }
        .onDisappear {
            stopAnimationTimer()
        }
    }
    
    private func triggerCompletionEffects(geometry: GeometryProxy) {
        // Pop animation
        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
            isPopping = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                isPopping = false
            }
        }
        
        // Create explosion of particles (wider spread with more pop)
        let centerX = geometry.size.width / 2
        let centerY: CGFloat = 6 // Middle of the bar
        
        for i in 0..<16 {
            let angle = Double(i) * 22.5 // 360 degrees / 16 particles for even wider coverage
            let radians = angle * .pi / 180.0
            let speed: CGFloat = 150.0 // Faster speed for more dramatic pop
            
            let velocity = CGPoint(
                x: CGFloat(cos(radians)) * speed,
                y: CGFloat(sin(radians)) * speed
            )
            
            let particle = Particle(
                position: CGPoint(x: centerX, y: centerY),
                velocity: velocity,
                scale: 0.0, // Start from 0 for explosive pop-out effect
                rotation: Double.random(in: 0...360),
                maxScale: 1.8,
                popOutDuration: 0.15
            )
            
            particles.append(particle)
        }
    }
    
    private func createParticles(at xPosition: CGFloat, geometry: GeometryProxy) {
        // Create 3-4 particles when XP increases (more particles for more pop)
        let numberOfParticles = Int.random(in: 3...4)
        
        for _ in 0..<numberOfParticles {
            // Wider horizontal spread and more vertical range with faster initial velocity
            let velocity = CGPoint(
                x: CGFloat.random(in: -80...80), // Even wider horizontal spread
                y: CGFloat.random(in: -80...(-40)) // More vertical range with faster upward motion
            )
            
            let particle = Particle(
                position: CGPoint(x: xPosition, y: 6),
                velocity: velocity,
                scale: 0.0, // Start from 0 for pop-out effect
                rotation: Double.random(in: 0...360),
                maxScale: 1.5,
                popOutDuration: 0.15
            )
            
            particles.append(particle)
        }
    }
    
    // MARK: - Animation Timer
    
    private func startAnimationTimer() {
        // Use 60fps for smooth animation (16.67ms per frame)
        animationTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 60.0, repeats: true) { _ in
            updateParticles()
        }
    }
    
    private func stopAnimationTimer() {
        animationTimer?.invalidate()
        animationTimer = nil
    }
    
    private func updateParticles() {
        let currentTime = Date()
        let gravity: CGFloat = 120.0
        let duration: Double = 2.0
        let dt: CGFloat = 1.0 / 60.0 // 60fps
        
        var particlesToRemove: [UUID] = []
        
        for index in particles.indices {
            var particle = particles[index]
            let elapsed = currentTime.timeIntervalSince(particle.startTime)
            
            // Remove particles that have exceeded duration
            if elapsed >= duration {
                particlesToRemove.append(particle.id)
                continue
            }
            
            let t = elapsed / duration
            
            // Update position with physics
            particle.position.x += particle.velocity.x * dt
            particle.position.y += particle.velocity.y * dt + gravity * dt * dt
            
            // Update velocity with gravity
            particle.velocity.y += gravity * dt
            
            // Smooth pop-out scale animation with easing
            if elapsed < particle.popOutDuration {
                // Pop-out phase: ease out cubic for smooth scale up
                let popT = elapsed / particle.popOutDuration
                let easedT = 1 - pow(1 - popT, 3) // Ease out cubic
                particle.scale = particle.maxScale * easedT
            } else {
                // Settle phase: smooth scale down
                let settleT = (elapsed - particle.popOutDuration) / (duration - particle.popOutDuration)
                let easedSettleT = 1 - pow(1 - settleT, 2) // Ease out quadratic
                particle.scale = particle.maxScale * (1.0 - easedSettleT * 0.6) // Scale down to 40% of max
            }
            
            // Smooth opacity fade
            let opacityEase = 1 - pow(1 - t, 2) // Ease out quadratic
            particle.opacity = 1.0 - (opacityEase * 0.9) // Keep visible longer
            
            // Smooth rotation (180 degrees per second)
            let rotationSpeed: Double = 180.0 // degrees per second
            particle.rotation += rotationSpeed * Double(dt)
            
            particles[index] = particle
        }
        
        // Remove expired particles
        if !particlesToRemove.isEmpty {
            particles.removeAll { particlesToRemove.contains($0.id) }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        XPProgressBar(progress: 0.3)
            .padding()
        
        XPProgressBar(progress: 0.7)
            .padding()
        
        XPProgressBar(progress: 1.0)
            .padding()
    }
}

