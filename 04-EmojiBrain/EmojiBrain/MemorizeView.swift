//
//  MemorizeView.swift
//  EmojiBrain
//
//  Created for EmojiBrain memory game
//

import SwiftUI

struct MemorizeView: View {
    @ObservedObject var gameState: GameState
    @State private var timeRemaining: TimeInterval = 0
    @State private var timer: Timer?
    @State private var opacity: Double = 1.0
    @State private var pulseScale: CGFloat = 1.0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Bright, energetic gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.4, green: 0.8, blue: 1.0),  // ฟ้าสด
                        Color(red: 0.6, green: 0.5, blue: 1.0),   // ม่วงอ่อน
                        Color(red: 1.0, green: 0.5, blue: 0.8)  // ชมพูสด
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header - สีขาวบนพื้นสี
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Question \(gameState.currentQuestion)")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.052, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text("of \(gameState.totalQuestions)")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.038, weight: .medium))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        
                        Spacer()
                        
                        if let mode = gameState.selectedMode {
                            Text(mode.rawValue)
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.042, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 10)
                                .background(
                                    Capsule()
                                        .fill(Color.white.opacity(0.3))
                                )
                        }
                    }
                    .padding(.horizontal, min(geometry.size.width * 0.06, 24))
                    .padding(.vertical, min(geometry.size.height * 0.04, 22))
                    .background(
                        Rectangle()
                            .fill(Color.white.opacity(0.2))
                    )
                    
                    Spacer()
                    
                    // Timer Section - ใหญ่และเด่น
                    VStack(spacing: 24) {
                        Text("Memorize! 👀")
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.08, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                        
                        ZStack {
                            // Outer glow
                            Circle()
                                .fill(
                                    timeRemaining <= 1 ?
                                    Color.red.opacity(0.4) :
                                    Color.white.opacity(0.3)
                                )
                                .frame(width: min(geometry.size.width * 0.4, 180), height: min(geometry.size.width * 0.4, 180))
                                .scaleEffect(pulseScale)
                                .blur(radius: 15)
                            
                            // Timer circle
                            Circle()
                                .fill(Color.white)
                                .frame(width: min(geometry.size.width * 0.35, 160), height: min(geometry.size.width * 0.35, 160))
                                .shadow(color: Color.black.opacity(0.2), radius: 15, x: 0, y: 8)
                            
                            Text("\(Int(timeRemaining))")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.18, weight: .black, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: timeRemaining <= 1 ?
                                        [Color.red, Color.pink] :
                                        [Color.blue, Color.purple],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .contentTransition(.numericText())
                        }
                    }
                    .padding(.bottom, min(geometry.size.height * 0.05, 35))
                    
                    // Emoji Sequence - Card สีขาวน่าเล่น (ขึ้นบรรทัดใหม่และกึ่งกลาง)
                    let emojiCount = gameState.emojiSequence.count
                    
                    // กำหนด layout ตามจำนวน emoji
                    let (itemsPerRow, emojiLayout): (Int, [[Int]]) = {
                        switch emojiCount {
                        case 2, 3:
                            return (3, [Array(0..<emojiCount)])
                        case 4:
                            return (2, [[0, 1], [2, 3]])  // 2x2
                        case 5:
                            return (3, [[0, 1, 2], [3, 4]])  // 3-2 layout
                        default:
                            return (3, [Array(0..<emojiCount)])
                        }
                    }()
                    
                    VStack(spacing: min(geometry.size.width * 0.03, 14)) {
                        ForEach(emojiLayout.indices, id: \.self) { rowIndex in
                            HStack(spacing: min(geometry.size.width * 0.03, 14)) {
                                Spacer()
                                ForEach(emojiLayout[rowIndex], id: \.self) { index in
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 18)
                                            .fill(Color.white)
                                            .frame(
                                                width: min(
                                                    geometry.size.width * (emojiCount <= 3 ? 0.2 : 0.18),
                                                    emojiCount <= 3 ? 100 : 85
                                                ),
                                                height: min(
                                                    geometry.size.width * (emojiCount <= 3 ? 0.2 : 0.18),
                                                    emojiCount <= 3 ? 100 : 85
                                                )
                                            )
                                            .shadow(color: Color.black.opacity(0.15), radius: 12, x: 0, y: 6)
                                        
                                        Text(gameState.emojiSequence[index])
                                            .font(.system(size: min(
                                                geometry.size.width,
                                                geometry.size.height
                                            ) * (emojiCount <= 3 ? 0.12 : 0.1)))
                                    }
                                    .opacity(opacity)
                                    .scaleEffect(opacity)
                                    .animation(.spring(response: 0.4, dampingFraction: 0.7).delay(Double(index) * 0.1), value: opacity)
                                }
                                Spacer()
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, min(geometry.size.width * 0.06, 24))
                    .padding(.vertical, min(geometry.size.height * 0.03, 22))
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.white.opacity(0.95))
                            .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                    )
                    .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                    
                    Spacer()
                    
                    // Progress Bar - สีสันสดใส
                    VStack(spacing: 14) {
                        HStack {
                            Text("Progress")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.042, weight: .bold))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Text("\(gameState.currentQuestion)/\(gameState.totalQuestions)")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.042, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                        
                        GeometryReader { progressGeometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white.opacity(0.3))
                                    .frame(height: min(progressGeometry.size.height * 0.5, 14))
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 1.0, green: 0.6, blue: 0.2),
                                                Color(red: 1.0, green: 0.3, blue: 0.5),
                                                Color(red: 0.8, green: 0.2, blue: 0.8)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(
                                        width: progressGeometry.size.width * CGFloat(gameState.currentQuestion) / CGFloat(gameState.totalQuestions),
                                        height: min(progressGeometry.size.height * 0.5, 14)
                                    )
                                    .animation(.spring(response: 0.5, dampingFraction: 0.8), value: gameState.currentQuestion)
                            }
                        }
                        .frame(height: min(geometry.size.height * 0.04, 14))
                        .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                    }
                    .padding(.bottom, min(geometry.size.height * 0.06, 38))
                }
            }
            .onAppear {
                startTimer()
            }
            .onDisappear {
                timer?.invalidate()
            }
        }
    }
    
    private func startTimer() {
        guard let mode = gameState.selectedMode else { return }
        
        timeRemaining = mode.memorizeTime
        opacity = 1.0
        pulseScale = 1.0
        
        // Pulse animation
        withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
            pulseScale = 1.15
        }
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 0.1
                
                // Fade out effect in the last second
                if timeRemaining <= 1.0 {
                    opacity = max(0.3, timeRemaining)
                    withAnimation(.easeInOut(duration: 0.1)) {
                        pulseScale = 1.0
                    }
                }
            } else {
                timer?.invalidate()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    gameState.gamePhase = .recall
                }
            }
        }
    }
}

#Preview {
    MemorizeView(gameState: {
        let state = GameState()
        state.selectedMode = .medium
        state.currentQuestion = 1
        state.generateNewSequence()
        return state
    }())
}
