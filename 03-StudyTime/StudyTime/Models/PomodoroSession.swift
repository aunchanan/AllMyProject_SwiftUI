import Foundation

struct PomodoroSession: Identifiable, Codable {
    let id: UUID
    let date: Date
    let workDuration: TimeInterval
    let breakDuration: TimeInterval
    let completedCycles: Int
}
