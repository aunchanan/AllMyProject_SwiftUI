//
//  HomeView.swift
//  EmojiBrain
//
//  Created for EmojiBrain memory game
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var gameState: GameState
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Bright, playful gradient background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.9, blue: 0.6),  // สีเหลืองอ่อน
                        Color(red: 1.0, green: 0.7, blue: 0.5),  // สีส้มอ่อน
                        Color(red: 1.0, green: 0.6, blue: 0.7)   // สีชมพูอ่อน
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Decorative emoji circles
                VStack {
                    HStack {
                        Text("🎮")
                            .font(.system(size: 60))
                            .opacity(0.3)
                        Spacer()
                        Text("🎯")
                            .font(.system(size: 50))
                            .opacity(0.3)
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 60)
                    
                    Spacer()
                    
                    HStack {
                        Text("⭐")
                            .font(.system(size: 45))
                            .opacity(0.3)
                        Spacer()
                        Text("🎨")
                            .font(.system(size: 55))
                            .opacity(0.3)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 100)
                }
                
                VStack(spacing: 0) {
                    Spacer()
                        .frame(height: min(geometry.size.height * 0.08, 50))
                    
                    // Title Section - ไม่มี emoji สมอง
                    VStack(spacing: 16) {
                        Text("Emoji Brain")
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.12, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.9, green: 0.3, blue: 0.5),
                                        Color(red: 0.5, green: 0.3, blue: 0.9),
                                        Color(red: 0.2, green: 0.6, blue: 0.9)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 3)
                        
                        Text("Test your memory with emojis! 🧩")
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.048, weight: .semibold))
                            .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .padding(.bottom, min(geometry.size.height * 0.06, 40))
                    
                    // Difficulty Buttons - สีสันสดใส
                    VStack(spacing: min(geometry.size.height * 0.03, 20)) {
                        ForEach(Difficulty.allCases, id: \.self) { difficulty in
                            DifficultyButton(
                                difficulty: difficulty,
                                gameState: gameState,
                                geometry: geometry
                            )
                        }
                    }
                    .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                    .padding(.bottom, min(geometry.size.height * 0.05, 30))
                    
                    // Instructions Section - ดูเป็นข้อมูล ไม่ใช่ปุ่ม
                    VStack(spacing: 12) {
                        HStack(spacing: 10) {
                            Text("💡")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.055))
                            Text("How to Play")
                                .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.05, weight: .bold))
                                .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                        }
                        
                        Text("Memorize the emoji sequence, then select them in the correct order!")
                            .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.042, weight: .regular))
                            .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                            .multilineTextAlignment(.center)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.horizontal, 20)
                    }
                    .padding(.vertical, min(geometry.size.height * 0.03, 20))
                    .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.7))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 0.9, green: 0.9, blue: 0.9), lineWidth: 1.5)
                            )
                    )
                    .padding(.horizontal, min(geometry.size.width * 0.08, 30))
                    .padding(.bottom, min(geometry.size.height * 0.06, 40))
                    
                    Spacer()
                }
            }
        }
    }
}

struct DifficultyButton: View {
    let difficulty: Difficulty
    @ObservedObject var gameState: GameState
    let geometry: GeometryProxy
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                gameState.startMode(difficulty)
            }
        }) {
            HStack(spacing: 18) {
                // Large emoji icon
                ZStack {
                    Circle()
                        .fill(difficultyGradient(for: difficulty))
                        .frame(width: min(geometry.size.width * 0.18, 85), height: min(geometry.size.width * 0.18, 85))
                        .shadow(color: difficultyColor(for: difficulty).opacity(0.4), radius: 12, x: 0, y: 6)
                    
                    Text(difficultyEmoji(for: difficulty))
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.08))
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(difficulty.rawValue)
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.062, weight: .bold))
                        .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                    
                    Text(difficultyDescription(for: difficulty))
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.045, weight: .medium))
                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                        .fixedSize(horizontal: false, vertical: true)
                        .lineLimit(nil)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
                
                Image(systemName: "arrow.right.circle.fill")
                    .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.06))
                    .foregroundColor(difficultyColor(for: difficulty))
            }
            .padding(.vertical, min(geometry.size.height * 0.04, 28))
            .padding(.horizontal, min(geometry.size.width * 0.06, 26))
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.12), radius: 15, x: 0, y: 6)
            )
        }
        .buttonStyle(PlayfulButtonStyle())
    }
    
    private func difficultyEmoji(for difficulty: Difficulty) -> String {
        switch difficulty {
        case .easy: return "😊"
        case .medium: return "😎"
        case .hard: return "🔥"
        }
    }
    
    private func difficultyDescription(for difficulty: Difficulty) -> String {
        switch difficulty {
        case .easy:
            return "2-3 emojis • 4 seconds"
        case .medium:
            return "3-4 emojis • 3 seconds"
        case .hard:
            return "4-5 emojis • 3 seconds"
        }
    }
    
    private func difficultyColor(for difficulty: Difficulty) -> Color {
        switch difficulty {
        case .easy: return Color(red: 0.2, green: 0.8, blue: 0.4)  // เขียวสด
        case .medium: return Color(red: 1.0, green: 0.6, blue: 0.2)  // ส้มสด
        case .hard: return Color(red: 1.0, green: 0.3, blue: 0.3)  // แดงสด
        }
    }
    
    private func difficultyGradient(for difficulty: Difficulty) -> LinearGradient {
        switch difficulty {
        case .easy:
            return LinearGradient(
                colors: [
                    Color(red: 0.4, green: 0.95, blue: 0.6),
                    Color(red: 0.2, green: 0.85, blue: 0.5)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .medium:
            return LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.75, blue: 0.4),
                    Color(red: 1.0, green: 0.6, blue: 0.2)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .hard:
            return LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.5, blue: 0.5),
                    Color(red: 1.0, green: 0.3, blue: 0.3)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
}

struct PlayfulButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

struct ModernButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .opacity(configuration.isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    HomeView(gameState: GameState())
}
