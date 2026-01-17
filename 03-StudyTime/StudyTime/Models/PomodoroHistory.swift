import Foundation

struct PomodoroHistory: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var duration: Int
    var completed: Bool
}
