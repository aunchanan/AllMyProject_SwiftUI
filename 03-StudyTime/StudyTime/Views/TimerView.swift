import SwiftUI

struct TimerView: View {
    @ObservedObject var vm: PomodoroTimerViewModel

    private func formatTime(_ seconds: TimeInterval) -> String {
        let s = Int(seconds)
        return String(format: "%02d:%02d", s / 60, s % 60)
    }

    var body: some View {
        VStack(spacing: 40) {
            // Timer Circle with Modern Design
            ZStack {
                // Outer glow effect
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color.white.opacity(0.1),
                                Color.clear
                            ],
                            center: .center,
                            startRadius: 100,
                            endRadius: 150
                        )
                    )
                    .frame(width: 300, height: 300)
                    .blur(radius: 20)
                
                // Background circle
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.2), Color.white.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 18
                    )
                    .frame(width: 280, height: 280)

                // Progress circle with gradient
                Circle()
                    .trim(from: 0, to: CGFloat(vm.progress))
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color(red: 0.5, green: 0.8, blue: 1.0),
                                Color(red: 0.7, green: 0.5, blue: 1.0),
                                Color(red: 1.0, green: 0.6, blue: 0.8)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 18, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .frame(width: 280, height: 280)
                    .shadow(color: Color.purple.opacity(0.5), radius: 10, x: 0, y: 0)
                    .animation(.linear, value: vm.progress)

                // Content
                VStack(spacing: 12) {
                    Text(vm.state == .work ? "Focus" :
                         vm.state == .shortBreak ? "Short Break" :
                         vm.state == .longBreak ? "Long Break" : "Ready")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                        .textCase(.uppercase)
                        .tracking(2)
                    
                    Text(formatTime(vm.remaining))
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
                }
            }
            .padding(.top, 20)

            // Buttons with modern styling
            HStack(spacing: 20) {
                Button {
                    if vm.state == .work {
                        vm.pause()
                    } else {
                        vm.startWork()
                    }
                } label: {
                    Text(vm.state == .work ? "Pause" : "Start")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(minWidth: 140, minHeight: 56)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.5, green: 0.8, blue: 1.0),
                                    Color(red: 0.7, green: 0.5, blue: 1.0)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.purple.opacity(0.4), radius: 15, x: 0, y: 8)
                }
                .buttonStyle(.plain)

                Button {
                    vm.resetToIdle()
                } label: {
                    Text("Reset")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(minWidth: 140, minHeight: 56)
                        .background(
                            Color.white.opacity(0.2)
                        )
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal)

            // Cycle indicator with modern card
            HStack {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .foregroundColor(.white.opacity(0.8))
                Text("Cycle: \(vm.currentCycle)")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(
                Color.white.opacity(0.15)
                    .cornerRadius(20)
                    .blur(radius: 10)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
