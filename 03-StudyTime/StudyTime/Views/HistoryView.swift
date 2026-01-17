import SwiftUI

struct HistoryView: View {
    @State private var sessions: [PomodoroSession] = []

    var body: some View {
        ZStack {
            // Gradient Background
            LinearGradient(
                colors: [
                    Color(red: 0.2, green: 0.1, blue: 0.4),
                    Color(red: 0.3, green: 0.2, blue: 0.5),
                    Color(red: 0.4, green: 0.3, blue: 0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            if sessions.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "clock.badge.questionmark")
                        .font(.system(size: 60))
                        .foregroundColor(.white.opacity(0.5))
                    Text("No history yet")
                        .font(.system(size: 20, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                }
            } else {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(sessions) { session in
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(session.date, style: .date)
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                        .foregroundColor(.white)
                                    
                                    HStack(spacing: 16) {
                                        Label("\(Int(session.workDuration / 60)) min", systemImage: "timer")
                                        Label("\(session.completedCycles) cycles", systemImage: "arrow.triangle.2.circlepath")
                                    }
                                    .font(.system(size: 14, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.8))
                                }
                                
                                Spacer()
                                
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(Color(red: 0.6, green: 0.65, blue: 1.0))
                                    .font(.system(size: 24))
                            }
                            .padding(20)
                            .background(
                                Color.white.opacity(0.15)
                                    .cornerRadius(16)
                                    .blur(radius: 10)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.3),
                                                Color.white.opacity(0.1)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 1
                                    )
                            )
                            .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("History")
        .toolbarColorScheme(.dark, for: .navigationBar)
        .task {
            sessions = PersistenceService.shared.loadSessions()
        }
    }
}
