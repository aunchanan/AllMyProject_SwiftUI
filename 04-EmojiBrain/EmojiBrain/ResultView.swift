//
//  ResultView.swift
//  EmojiBrain
//
//  Created for EmojiBrain memory game
//

import SwiftUI

struct ResultView: View {
    @ObservedObject var gameState: GameState
    @State private var animateScore = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Bright, celebratory gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.8, blue: 0.4),  // เหลืองสด
                        Color(red: 1.0, green: 0.6, blue: 0.5),  // ส้มสด
                        Color(red: 1.0, green: 0.5, blue: 0.7)   // ชมพูสด
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Decorative emojis
                VStack {
                    HStack {
                        Text("🎊")
                            .font(.system(size: 50))
                            .opacity(0.4)
                        Spacer()
                        Text("✨")
                            .font(.system(size: 45))
                            .opacity(0.4)
                    }
                    .padding(.horizontal, 50)
                    .padding(.top, 80)
                    
                    Spacer()
                    
                    HStack {
                        Text("🏆")
                            .font(.system(size: 40))
                            .opacity(0.4)
                        Spacer()
                        Text("🎈")
                            .font(.system(size: 48))
                            .opacity(0.4)
                    }
                    .padding(.horizontal, 50)
                    .padding(.bottom, 120)
                }
                
                VStack(spacing: 0) {
                    Spacer()
                        .frame(height: min(geometry.size.height * 0.08, 50))
                    
                    // Result Icon
                    VStack(spacing: 22) {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.3))
                                .frame(width: min(geometry.size.width * 0.35, 170), height: min(geometry.size.width * 0.35, 170))
                                .blur(radius: 20)
                            
                            Text(resultEmoji)
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.16))
                                .scaleEffect(animateScore ? 1.15 : 1.0)
                        }
                        
                        Text(resultTitle)
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.1, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: Color.black.opacity(0.2), radius: 6, x: 0, y: 3)
                        
                        Text(resultMessage)
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.048, weight: .semibold))
                            .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                            .multilineTextAlignment(.center)
                            .lineLimit(3)
                            .padding(.horizontal, 50)
                    }
                    .padding(.bottom, min(geometry.size.height * 0.05, 40))
                    
                    Spacer()
                    
                    // Score Display Card - สีขาวสดใส
                    VStack(spacing: 22) {
                        Text("Your Score")
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.06, weight: .bold))
                            .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                        
                        HStack(alignment: .firstTextBaseline, spacing: 12) {
                            Text("\(gameState.score)")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.2, weight: .black, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 1.0, green: 0.4, blue: 0.4),
                                            Color(red: 0.8, green: 0.2, blue: 0.8),
                                            Color(red: 0.4, green: 0.4, blue: 1.0)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .contentTransition(.numericText())
                                .scaleEffect(animateScore ? 1.1 : 1.0)
                            
                            Text("/ \(gameState.totalQuestions)")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.09, weight: .bold))
                                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                        }
                        
                        // Progress Bar
                        GeometryReader { progressGeometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color(red: 0.95, green: 0.95, blue: 0.95))
                                    .frame(height: min(progressGeometry.size.height * 0.45, 18))
                                
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 1.0, green: 0.5, blue: 0.3),
                                                Color(red: 1.0, green: 0.3, blue: 0.5),
                                                Color(red: 0.8, green: 0.2, blue: 0.8)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .frame(
                                        width: progressGeometry.size.width * CGFloat(gameState.score) / CGFloat(gameState.totalQuestions),
                                        height: min(progressGeometry.size.height * 0.45, 18)
                                    )
                                    .animation(.spring(response: 0.8, dampingFraction: 0.8), value: gameState.score)
                            }
                        }
                        .frame(height: min(geometry.size.height * 0.045, 18))
                        .padding(.horizontal, min(geometry.size.width * 0.1, 50))
                    }
                    .padding(.vertical, min(geometry.size.height * 0.045, 32))
                    .padding(.horizontal, min(geometry.size.width * 0.08, 32))
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color.white)
                            .shadow(color: Color.black.opacity(0.2), radius: 30, x: 0, y: 15)
                    )
                    .padding(.horizontal, min(geometry.size.width * 0.08, 32))
                    
                    Spacer()
                    
                    // Action Buttons - สีสันสดใส
                    VStack(spacing: min(geometry.size.height * 0.025, 18)) {
                        Button(action: {
                            if let mode = gameState.selectedMode {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    gameState.startMode(mode)
                                }
                            }
                        }) {
                            HStack {
                                Image(systemName: "arrow.clockwise")
                                Text("Play Again")
                            }
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.055, weight: .black))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, min(geometry.size.height * 0.032, 24))
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 0.2, green: 0.8, blue: 0.4),
                                                Color(red: 0.1, green: 0.7, blue: 0.5)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .shadow(color: Color.green.opacity(0.4), radius: 15, x: 0, y: 8)
                            )
                        }
                        .buttonStyle(PlayfulButtonStyle())
                        
                        Button(action: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                gameState.resetGame()
                            }
                        }) {
                            HStack {
                                Image(systemName: "house.fill")
                                Text("Back to Home")
                            }
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.05, weight: .bold))
                            .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, min(geometry.size.height * 0.03, 22))
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color(red: 0.9, green: 0.9, blue: 0.9), lineWidth: 2)
                                    )
                                    .shadow(color: Color.black.opacity(0.1), radius: 12, x: 0, y: 6)
                            )
                        }
                        .buttonStyle(PlayfulButtonStyle())
                    }
                    .padding(.horizontal, min(geometry.size.width * 0.08, 32))
                    .padding(.bottom, min(geometry.size.height * 0.06, 42))
                }
            }
            .onAppear {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.3)) {
                    animateScore = true
                }
            }
        }
    }
    
    private var resultEmoji: String {
        if gameState.isModeCompleted {
            return "🎉"
        } else if gameState.score > 0 {
            return "👍"
        } else {
            return "😢"
        }
    }
    
    private var resultTitle: String {
        if gameState.isModeCompleted {
            return "Congratulations!"
        } else {
            return "Game Over"
        }
    }
    
    private var resultMessage: String {
        if gameState.isModeCompleted {
            return "You completed all \(gameState.totalQuestions) questions correctly! Amazing memory!"
        } else {
            return "You got \(gameState.score) out of \(gameState.totalQuestions) questions correct. Keep practicing!"
        }
    }
}

#Preview {
    ResultView(gameState: {
        let state = GameState()
        state.score = 3
        state.isModeCompleted = false
        return state
    }())
}
