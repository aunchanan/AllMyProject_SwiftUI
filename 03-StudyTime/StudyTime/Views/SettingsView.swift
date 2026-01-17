import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @State private var settings = PersistenceService.shared.loadSettings()
    var vm: PomodoroTimerViewModel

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
            
            ScrollView {
                VStack(spacing: 24) {
                    // Durations Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Durations")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        VStack(spacing: 16) {
                            SettingRow(
                                title: "Work",
                                value: "\(settings.workMinutes) min",
                                icon: "timer",
                                action: {
                                    if settings.workMinutes < 90 {
                                        settings.workMinutes += 5
                                    }
                                },
                                decreaseAction: {
                                    if settings.workMinutes > 5 {
                                        settings.workMinutes -= 5
                                    }
                                }
                            )
                            
                            SettingRow(
                                title: "Short Break",
                                value: "\(settings.shortBreakMinutes) min",
                                icon: "cup.and.saucer",
                                action: {
                                    if settings.shortBreakMinutes < 30 {
                                        settings.shortBreakMinutes += 1
                                    }
                                },
                                decreaseAction: {
                                    if settings.shortBreakMinutes > 1 {
                                        settings.shortBreakMinutes -= 1
                                    }
                                }
                            )
                            
                            SettingRow(
                                title: "Long Break",
                                value: "\(settings.longBreakMinutes) min",
                                icon: "moon.stars",
                                action: {
                                    if settings.longBreakMinutes < 60 {
                                        settings.longBreakMinutes += 5
                                    }
                                },
                                decreaseAction: {
                                    if settings.longBreakMinutes > 5 {
                                        settings.longBreakMinutes -= 5
                                    }
                                }
                            )
                            
                            SettingRow(
                                title: "Cycles before long break",
                                value: "\(settings.cyclesBeforeLongBreak)",
                                icon: "arrow.triangle.2.circlepath",
                                action: {
                                    if settings.cyclesBeforeLongBreak < 8 {
                                        settings.cyclesBeforeLongBreak += 1
                                    }
                                },
                                decreaseAction: {
                                    if settings.cyclesBeforeLongBreak > 1 {
                                        settings.cyclesBeforeLongBreak -= 1
                                    }
                                }
                            )
                        }
                    }
                    
                    // Sound Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Preferences")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        HStack {
                            Image(systemName: "speaker.wave.2")
                                .foregroundColor(.white.opacity(0.8))
                                .font(.system(size: 20))
                            
                            Text("Play sound")
                                .font(.system(size: 18, weight: .medium, design: .rounded))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Toggle("", isOn: $settings.playSound)
                                .tint(Color(red: 0.6, green: 0.65, blue: 1.0))
                        }
                        .padding(20)
                        .background(
                            Color.white.opacity(0.15)
                                .cornerRadius(16)
                                .blur(radius: 10)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                    }
                    
                    // Save Button
                    Button {
                        PersistenceService.shared.saveSettings(settings)
                        vm.updateSettings(settings)
                        dismiss()
                    } label: {
                        Text("Save Settings")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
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
                    .padding(.top, 8)
                }
                .padding()
            }
        }
        .navigationTitle("Settings")
        .toolbarColorScheme(.light, for: .navigationBar)
    }
}

struct SettingRow: View {
    let title: String
    let value: String
    let icon: String
    let action: () -> Void
    let decreaseAction: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white.opacity(0.8))
                .font(.system(size: 20))
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                Text(value)
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            HStack(spacing: 12) {
                Button {
                    decreaseAction()
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 24))
                }
                
                Button {
                    action()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(Color(red: 0.6, green: 0.65, blue: 1.0))
                        .font(.system(size: 24))
                }
            }
        }
        .padding(20)
        .background(
            Color.white.opacity(0.15)
                .cornerRadius(16)
                .blur(radius: 10)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}
