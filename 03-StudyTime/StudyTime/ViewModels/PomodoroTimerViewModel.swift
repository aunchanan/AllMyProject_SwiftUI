import Foundation
import SwiftUI
import UserNotifications

final class PomodoroTimerViewModel: ObservableObject {
    enum State: String {
        case idle, work, shortBreak, longBreak, paused
    }

    @Published var state: State = .idle
    @Published var remaining: TimeInterval = 0
    @Published var progress: Double = 0
    @Published var currentCycle = 0

    private var timerTask: Task<Void, Never>?
    private var endDate: Date?
    private var settings: PomodoroSettings

    init(settings: PomodoroSettings = PersistenceService.shared.loadSettings()) {
        self.settings = settings
        resetToIdle()
        requestNotificationPermission()
    }

    func startWork() {
        startInterval(seconds: TimeInterval(settings.workMinutes * 60), nextState: .work)
    }

    func startBreak(isLong: Bool) {
        let seconds = TimeInterval(isLong ? settings.longBreakMinutes * 60 : settings.shortBreakMinutes * 60)
        startInterval(seconds: seconds, nextState: isLong ? .longBreak : .shortBreak)
    }

    private func startInterval(seconds: TimeInterval, nextState: State) {
        timerTask?.cancel()
        state = nextState
        remaining = seconds
        progress = 0
        endDate = Date().addingTimeInterval(seconds)
        scheduleNotification(at: endDate!, title: "Time's up!", body: nextState == .work ? "Take a break 🌿" : "Back to focus 💪")

        timerTask = Task { [weak self] in
            guard let self = self else { return }
            while !Task.isCancelled && self.remaining > 0 {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                await MainActor.run {
                    if let end = self.endDate {
                        self.remaining = max(0, end.timeIntervalSinceNow)
                        let total = (nextState == .work) ? TimeInterval(self.settings.workMinutes * 60)
                                   : (nextState == .shortBreak ? TimeInterval(self.settings.shortBreakMinutes * 60)
                                                               : TimeInterval(self.settings.longBreakMinutes * 60))
                        self.progress = 1 - (self.remaining / total)
                    }
                }
            }
            await MainActor.run {
                if !Task.isCancelled {
                    self.intervalCompleted()
                }
            }
        }
    }

    func pause() {
        timerTask?.cancel()
        state = .paused
        if let end = endDate {
            remaining = max(0, end.timeIntervalSinceNow)
        }
    }

    func resetToIdle() {
        timerTask?.cancel()
        state = .idle
        remaining = TimeInterval(settings.workMinutes * 60)
        progress = 0
        currentCycle = 0
    }

    private func intervalCompleted() {
        if state == .work {
            currentCycle += 1
            let session = PomodoroSession(id: UUID(), date: Date(), workDuration: TimeInterval(settings.workMinutes * 60), breakDuration: 0, completedCycles: currentCycle)
            PersistenceService.shared.saveSession(session)
            if currentCycle % settings.cyclesBeforeLongBreak == 0 {
                startBreak(isLong: true)
            } else {
                startBreak(isLong: false)
            }
        } else {
            startWork()
        }
    }

    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    private func scheduleNotification(at date: Date, title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1, date.timeIntervalSinceNow), repeats: false)
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger))
    }

    func updateSettings(_ newSettings: PomodoroSettings) {
        self.settings = newSettings
        PersistenceService.shared.saveSettings(newSettings)
        resetToIdle()
    }
}
