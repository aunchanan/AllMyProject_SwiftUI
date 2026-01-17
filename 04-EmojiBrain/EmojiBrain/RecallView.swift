//
//  RecallView.swift
//  EmojiBrain
//
//  Created for EmojiBrain memory game
//

import SwiftUI

struct RecallView: View {
    @ObservedObject var gameState: GameState
    @State private var availableEmojis: [String] = []
    @State private var showFeedback: Bool = false
    @State private var feedbackMessage: String = ""
    @State private var feedbackColor: Color = .green
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Bright, playful gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.5, green: 0.9, blue: 1.0),  // ฟ้าสดใส
                        Color(red: 0.7, green: 0.6, blue: 1.0),  // ม่วงอ่อน
                        Color(red: 1.0, green: 0.6, blue: 0.9)   // ชมพูสดใส
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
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
                    
                    // Instructions
                    Text("Select emojis in order! 🎯")
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.055, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.top, min(geometry.size.height * 0.03, 22))
                        .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y: 3)
                    
                    // User's Answer Display - Card สีขาว (ปรับให้เล็กลงเมื่อมี emoji มาก)
                    VStack(spacing: 14) {
                        if gameState.userAnswer.isEmpty {
                            VStack(spacing: 12) {
                                Text("👆")
                                    .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.08))
                                Text("Tap emojis below to build your sequence")
                                    .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.038, weight: .semibold))
                                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.vertical, min(geometry.size.height * 0.025, 20))
                        } else {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: min(geometry.size.width * 0.03, 12)) {
                                    ForEach(gameState.userAnswer.indices, id: \.self) { index in
                                        ZStack {
                                            let answerSize = min(geometry.size.width * 0.14, 70)
                                            RoundedRectangle(cornerRadius: 16)
                                                .fill(
                                                    LinearGradient(
                                                        gradient: Gradient(colors: [
                                                            Color(red: 0.3, green: 0.7, blue: 1.0),
                                                            Color(red: 0.6, green: 0.4, blue: 1.0)
                                                        ]),
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .frame(width: answerSize, height: answerSize)
                                                .shadow(color: Color.blue.opacity(0.4), radius: 10, x: 0, y: 5)
                                            
                                            Text(gameState.userAnswer[index])
                                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.09))
                                            
                                            // Number badge
                                            Text("\(index + 1)")
                                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.028, weight: .bold))
                                                .foregroundColor(.white)
                                                .frame(width: min(geometry.size.width * 0.08, 28), height: min(geometry.size.width * 0.08, 28))
                                                .background(
                                                    Circle()
                                                        .fill(Color.white.opacity(0.3))
                                                )
                                                .offset(x: answerSize * 0.5 - 14, y: -answerSize * 0.5 + 14)
                                        }
                                    }
                                }
                                .padding(.horizontal, min(geometry.size.width * 0.05, 20))
                            }
                            .padding(.vertical, min(geometry.size.height * 0.015, 12))
                        }
                    }
                    .frame(minHeight: min(geometry.size.height * 0.16, 110))
                    .padding(.horizontal, min(geometry.size.width * 0.06, 24))
                    .padding(.vertical, min(geometry.size.height * 0.02, 16))
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white)
                            .shadow(color: Color.black.opacity(0.15), radius: 18, x: 0, y: 8)
                    )
                    .padding(.horizontal, min(geometry.size.width * 0.06, 24))
                    .padding(.top, min(geometry.size.height * 0.02, 16))
                    
                    // Available Emojis Grid - ขยายลงมาแทนการเลื่อน
                    let emojiCount = availableEmojis.count
                    let columnCount: Int = {
                        if emojiCount <= 6 {
                            return 3
                        } else if emojiCount <= 10 {
                            return 4
                        } else {
                            return 5
                        }
                    }()
                    // ลด spacing เมื่อมี emoji มาก
                    let gridSpacing = emojiCount > 10 ? min(geometry.size.height * 0.012, 10) : min(geometry.size.height * 0.018, 14)
                    let columns = Array(repeating: GridItem(.flexible(), spacing: min(geometry.size.width * 0.025, 10)), count: columnCount)
                    
                    LazyVGrid(columns: columns, spacing: gridSpacing) {
                        ForEach(availableEmojis, id: \.self) { emoji in
                            EmojiButton(
                                emoji: emoji,
                                isSelected: gameState.userAnswer.contains(emoji),
                                gameState: gameState,
                                geometry: geometry,
                                emojiCount: emojiCount
                            )
                        }
                    }
                    .padding(.horizontal, min(geometry.size.width * 0.05, 20))
                    .padding(.vertical, min(geometry.size.height * 0.015, 12))
                    
                    Spacer()
                    
                    // Action Buttons - สีสันสดใส
                    HStack(spacing: min(geometry.size.width * 0.05, 18)) {
                        Button(action: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                gameState.clearAnswer()
                            }
                        }) {
                            HStack {
                                Image(systemName: "arrow.counterclockwise")
                                Text("Clear")
                            }
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.048, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, min(geometry.size.height * 0.03, 22))
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color(red: 0.6, green: 0.6, blue: 0.6))
                                    .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                            )
                        }
                        .buttonStyle(PlayfulButtonStyle())
                        
                        Button(action: {
                            submitAnswer()
                        }) {
                            HStack {
                                Text("Submit")
                                Image(systemName: "checkmark.circle.fill")
                            }
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.048, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, min(geometry.size.height * 0.03, 22))
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(
                                        gameState.userAnswer.count == gameState.emojiSequence.count ?
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 0.2, green: 0.8, blue: 0.4),
                                                Color(red: 0.1, green: 0.7, blue: 0.5)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ) :
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color.gray.opacity(0.5),
                                                Color.gray.opacity(0.5)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .shadow(color: gameState.userAnswer.count == gameState.emojiSequence.count ? Color.green.opacity(0.4) : Color.clear, radius: 12, x: 0, y: 6)
                            )
                        }
                        .buttonStyle(PlayfulButtonStyle())
                        .disabled(gameState.userAnswer.count != gameState.emojiSequence.count)
                    }
                    .padding(.horizontal, min(geometry.size.width * 0.06, 26))
                    .padding(.bottom, min(geometry.size.height * 0.05, 32))
                }
            }
            .overlay(
                // Feedback overlay
                Group {
                    if showFeedback {
                        VStack {
                            Text(feedbackMessage)
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.08, weight: .black))
                                .foregroundColor(.white)
                                .padding(.horizontal, 50)
                                .padding(.vertical, 28)
                                .background(
                                    RoundedRectangle(cornerRadius: 28)
                                        .fill(feedbackColor)
                                        .shadow(color: Color.black.opacity(0.3), radius: 25, x: 0, y: 12)
                                )
                        }
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                .animation(.spring(response: 0.4, dampingFraction: 0.7), value: showFeedback)
            )
            .onAppear {
                availableEmojis = gameState.getAvailableEmojisForRecall()
            }
        }
    }
    
    private func submitAnswer() {
        let isCorrect = gameState.submitAnswer()
        
        if isCorrect {
            feedbackMessage = "Correct! ✓"
            feedbackColor = Color(red: 0.2, green: 0.8, blue: 0.4)
        } else {
            if gameState.isModeCompleted {
                feedbackMessage = "Perfect! All completed! 🎉"
                feedbackColor = Color(red: 0.2, green: 0.8, blue: 0.4)
            } else {
                feedbackMessage = "Wrong answer! 😢"
                feedbackColor = Color(red: 1.0, green: 0.3, blue: 0.3)
            }
        }
        
        showFeedback = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            showFeedback = false
            if isCorrect {
                gameState.gamePhase = .memorize
            }
        }
    }
}

struct EmojiButton: View {
    let emoji: String
    let isSelected: Bool
    @ObservedObject var gameState: GameState
    let geometry: GeometryProxy
    let emojiCount: Int
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                if isSelected {
                    gameState.removeFromAnswer(emoji)
                } else {
                    gameState.addToAnswer(emoji)
                }
            }
        }) {
            ZStack {
                // ปรับขนาดตามจำนวน emoji
                let buttonSize: CGFloat = {
                    if emojiCount > 10 {
                        return min(geometry.size.width * 0.16, 65)
                    } else if emojiCount > 6 {
                        return min(geometry.size.width * 0.17, 70)
                    } else {
                        return min(geometry.size.width * 0.19, 80)
                    }
                }()
                
                let fontSize: CGFloat = {
                    if emojiCount > 10 {
                        return min(geometry.size.width, geometry.size.height) * 0.075
                    } else if emojiCount > 6 {
                        return min(geometry.size.width, geometry.size.height) * 0.08
                    } else {
                        return min(geometry.size.width, geometry.size.height) * 0.09
                    }
                }()
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        isSelected ?
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.3, green: 0.7, blue: 1.0),
                                Color(red: 0.6, green: 0.4, blue: 1.0)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.white,
                                Color(red: 0.98, green: 0.98, blue: 0.98)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: buttonSize, height: buttonSize)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                isSelected ?
                                Color.white.opacity(0.5) :
                                Color(red: 0.9, green: 0.9, blue: 0.9),
                                lineWidth: isSelected ? 2.5 : 1
                            )
                    )
                    .shadow(color: isSelected ? Color.blue.opacity(0.4) : Color.black.opacity(0.1), radius: isSelected ? 12 : 5, x: 0, y: isSelected ? 6 : 2)
                
                Text(emoji)
                    .font(.system(size: fontSize))
            }
            .scaleEffect(isSelected ? 1.1 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    RecallView(gameState: {
        let state = GameState()
        state.selectedMode = .medium
        state.currentQuestion = 1
        state.generateNewSequence()
        return state
    }())
}
