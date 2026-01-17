import Foundation

final class PersistenceService {
    static let shared = PersistenceService()
    private let sessionsKey = "pomodoro.sessions"
    private let settingsKey = "pomodoro.settings"

    private init() {}

    func saveSession(_ session: PomodoroSession) {
        var all = loadSessions()
        all.insert(session, at: 0)
        if let data = try? JSONEncoder().encode(all) {
            UserDefaults.standard.set(data, forKey: sessionsKey)
        }
    }

    func loadSessions() -> [PomodoroSession] {
        guard let data = UserDefaults.standard.data(forKey: sessionsKey),
              let decoded = try? JSONDecoder().decode([PomodoroSession].self, from: data) else { return [] }
        return decoded
    }

    func saveSettings(_ s: PomodoroSettings) {
        if let data = try? JSONEncoder().encode(s) {
            UserDefaults.standard.set(data, forKey: settingsKey)
        }
    }

    func loadSettings() -> PomodoroSettings {
        guard let data = UserDefaults.standard.data(forKey: settingsKey),
              let decoded = try? JSONDecoder().decode(PomodoroSettings.self, from: data) else { return PomodoroSettings() }
        return decoded
    }
}
