//
//  GameState.swift
//  EmojiBrain
//
//  Created for EmojiBrain memory game
//

import SwiftUI
import Foundation
import Combine

enum GamePhase {
    case home
    case memorize
    case recall
    case result
}

enum Difficulty: String, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
    
    var emojiCountRange: ClosedRange<Int> {
        switch self {
        case .easy: return 2...3
        case .medium: return 3...4
        case .hard: return 4...5  // ส่วนใหญ่ 4 ตัว บางรอบ 5 ตัว
        }
    }
    
    var memorizeTime: TimeInterval {
        switch self {
        case .easy: return 4.0
        case .medium: return 3.0
        case .hard: return 3.0  // เปลี่ยนเป็น 3 วินาที
        }
    }
    
    var decoyCount: Int {
        switch self {
        case .easy: return 3  // เพิ่มตัวหลอกให้ Easy mode
        case .medium: return 5  // เพิ่มตัวหลอกให้ Medium mode
        case .hard: return 8  // เพิ่มตัวหลอกให้ Hard mode
        }
    }
    
    var totalEmojiOptions: Int {
        // จำนวน emoji ทั้งหมดที่แสดงใน recall phase (รวมตัวจริง + ตัวหลอก)
        switch self {
        case .easy: return emojiCountRange.upperBound + decoyCount  // 3-6 emojis
        case .medium: return emojiCountRange.upperBound + decoyCount  // 4-9 emojis
        case .hard: return emojiCountRange.upperBound + decoyCount  // 5-13 emojis
        }
    }
}

class GameState: ObservableObject {
    @Published var selectedMode: Difficulty?
    @Published var currentQuestion: Int = 1
    @Published var totalQuestions: Int = 5
    @Published var emojiSequence: [String] = []
    @Published var userAnswer: [String] = []
    @Published var gamePhase: GamePhase = .home
    @Published var isGameOver: Bool = false
    @Published var isModeCompleted: Bool = false
    @Published var score: Int = 0
    
    // Emojis ที่ไม่ใช่หน้าคน (สำหรับ Easy และ Medium)
    private let nonFaceEmojis = ["🍎", "🍌", "🍇", "🍊", "🍋", "🍉", "🍓", "🍑", "🍒", "🥝", "🍅", "🥑", "🥕", "🌽", "🥔", "🍠", "🥐", "🥨", "🥯", "🍞", "🥖", "🧀", "🥚", "🍳", "🥓", "🥞", "🍕", "🌮", "🌯", "🥙", "🥗", "🍔", "🍟", "🍗", "🍖", "🌭", "🍝", "🍜", "🍲", "🍛", "🍣", "🍱", "🍘", "🍙", "🍚", "🍥", "🥮", "🍢", "🍡", "🍧", "🍨", "🍦", "🥧", "🍰", "🎂", "🍮", "🍭", "🍬", "🍫", "🍿", "🍩", "🍪", "🌰", "🥜", "☕", "🍵", "🥤", "🍶", "🍺", "🍻", "🥂", "🍷", "🥃", "🍸", "🍹", "🧃", "🧉", "🧊", "🥛", "🍼", "🚗", "🚕", "🚙", "🚌", "🚎", "🏎", "🚓", "🚑", "🚒", "🚐", "🚚", "🚛", "🚜", "🛴", "🚲", "🛵", "🏍", "🛺", "🚨", "🚔", "🚍", "🚘", "🚖", "🚡", "🚠", "🚟", "🚃", "🚋", "🚞", "🚝", "🚄", "🚅", "🚈", "🚂", "🚆", "🚇", "🚊", "🚉", "✈️", "🛫", "🛬", "🛩", "💺", "🚁", "🚟", "🚀", "🛸", "🚤", "🛥", "🛳", "⛴", "🚢", "⚓", "⛽", "🚧", "🚦", "🚥", "🗺", "🗿", "🗽", "🗼", "🏰", "🏯", "🏟", "🎡", "🎢", "🎠", "⛲", "⛱", "🏖", "🏝", "🏜", "🌋", "⛰", "🏔", "🗻", "🏕", "⛺", "🏠", "🏡", "🏘", "🏚", "🏗", "🏭", "🏢", "🏬", "🏣", "🏤", "🏥", "🏦", "🏨", "🏪", "🏫", "🏩", "💒", "🏛", "⛪", "🕌", "🕍", "🕋", "⛩", "🛤", "🛣", "🗾", "🎑", "🏞", "🌅", "🌄", "🌠", "🎇", "🎆", "🌇", "🌆", "🏙", "🌃", "🌌", "🌉", "🌁", "🐶", "🐱", "🐭", "🐹", "🐰", "🦊", "🐻", "🐼", "🐨", "🐯", "🦁", "🐮", "🐷", "🐽", "🐸", "🐵", "🙈", "🙉", "🙊", "🐒", "🐔", "🐧", "🐦", "🐤", "🐣", "🐥", "🦆", "🦅", "🦉", "🦇", "🐺", "🐗", "🐴", "🦄", "🐝", "🐛", "🦋", "🐌", "🐞", "🐜", "🦟", "🦗", "🕷", "🦂", "🐢", "🐍", "🦎", "🦖", "🦕", "🐙", "🦑", "🦐", "🦞", "🦀", "🐡", "🐠", "🐟", "🐬", "🐳", "🐋", "🦈", "🐊", "🐅", "🐆", "🦓", "🦍", "🦧", "🐘", "🦛", "🦏", "🐪", "🐫", "🦒", "🦘", "🦃", "🐓", "🦤", "🦚", "🦜", "🦢", "🦩", "🕊", "🐇", "🦝", "🦨", "🦡", "🦦", "🦥", "🐁", "🐀", "🐿", "🦔", "🌲", "🌳", "🌴", "🌵", "🌷", "🌹", "🥀", "🌺", "🌻", "🌼", "🌷", "🌱", "🌿", "🍀", "🍁", "🍂", "🍃", "🌾", "🌿", "☘️", "🍀", "🎍", "🎋", "🍃", "🍂", "🍁", "🍄", "🌰", "🎃", "🎄", "🎅", "🎁", "🎀", "🎈", "🎉", "🎊", "🎋", "🎍", "🎎", "🎏", "🎐", "🎑", "🧧", "🎀", "🎁", "🎗", "🎟", "🎫", "🎪", "🎭", "🩰", "🎨", "🎬", "🎤", "🎧", "🎼", "🎵", "🎶", "🎹", "🥁", "🎷", "🎺", "🎸", "🪕", "🎻", "🎲", "♟", "🎯", "🎳", "🎮", "🎰", "🧩", "🎯", "🎲", "♟", "🎳", "🎮", "🎰", "🧩", "🏀", "🏈", "⚽", "⚾", "🥎", "🎾", "🏐", "🏉", "🥏", "🎱", "🏓", "🏸", "🏒", "🏑", "🥍", "🏏", "🥅", "⛳", "🏹", "🎣", "🥊", "🥋", "🎽", "🛹", "🛷", "⛸", "🥌", "🎿", "⛷", "🏂", "🏋️", "🤼", "🤸", "🤺", "⛹️", "🤹", "🧘", "🏄", "🏊", "🤽", "🚣", "🧗", "🚵", "🚴", "🏇", "🧘", "🏄", "🏊", "🤽", "🚣", "🧗", "🚵", "🚴", "🏇", "🎪", "🎭", "🎨", "🎬", "🎤", "🎧", "🎼", "🎵", "🎶", "🎹", "🥁", "🎷", "🎺", "🎸", "🪕", "🎻", "🎲", "♟", "🎯", "🎳", "🎮", "🎰", "🧩"]
    
    // Emojis หน้าคน (สำหรับ Hard)
    private let faceEmojis = ["😀", "😃", "😄", "😁", "😆", "😅", "🤣", "😂", "🙂", "🙃", "😉", "😊", "😇", "🥰", "😍", "🤩", "😘", "😗", "😚", "😙", "😋", "😛", "😜", "🤪", "😝", "🤑", "🤗", "🤭", "🤫", "🤔", "🤐", "🤨", "😐", "😑", "😶", "😏", "😒", "🙄", "😬", "🤥", "😌", "😔", "😪", "🤤", "😴", "😷", "🤒", "🤕", "🤢", "🤮", "🤧", "🥵", "🥶", "😶‍🌫️", "😵", "😵‍💫", "🤯", "🤠", "🥳", "😎", "🤓", "🧐", "😕", "😟", "🙁", "☹️", "😮", "😯", "😲", "😳", "🥺", "😦", "😧", "😨", "😰", "😥", "😢", "😭", "😱", "😖", "😣", "😞", "😓", "😩", "😫", "🥱", "😤", "😡", "😠", "🤬", "😈", "👿", "💀", "☠️", "💩", "🤡", "👹", "👺", "👻", "👽", "👾", "🤖", "😺", "😸", "😹", "😻", "😼", "😽", "🙀", "😿", "😾"]
    
    // Get available emojis based on difficulty
    private var availableEmojis: [String] {
        guard let mode = selectedMode else { return faceEmojis }
        switch mode {
        case .easy, .medium:
            return nonFaceEmojis
        case .hard:
            return faceEmojis
        }
    }
    
    func startMode(_ mode: Difficulty) {
        selectedMode = mode
        currentQuestion = 1
        score = 0
        isGameOver = false
        isModeCompleted = false
        userAnswer = []
        generateNewSequence()
        gamePhase = .memorize
    }
    
    func generateNewSequence() {
        guard let mode = selectedMode else { return }
        
        let count = Int.random(in: mode.emojiCountRange)
        var sequence: [String] = []
        var usedEmojis: Set<String> = []
        
        // Generate unique emojis for the sequence
        while sequence.count < count {
            let randomEmoji = availableEmojis.randomElement()!
            if !usedEmojis.contains(randomEmoji) {
                sequence.append(randomEmoji)
                usedEmojis.insert(randomEmoji)
            }
        }
        
        emojiSequence = sequence
        userAnswer = []
    }
    
    func getAvailableEmojisForRecall() -> [String] {
        guard let mode = selectedMode else { return [] }
        
        var allEmojis: [String] = []
        var usedEmojis = Set(emojiSequence)
        
        // เพิ่ม emoji จาก sequence ที่ต้องจำ
        allEmojis.append(contentsOf: emojiSequence)
        
        // เพิ่มตัวหลอก (decoy emojis) ให้มากขึ้นและสุ่มกระจาย
        let decoyCount = mode.decoyCount
        var decoysAdded = 0
        var attempts = 0
        let maxAttempts = availableEmojis.count * 2  // ป้องกัน infinite loop
        
        // สุ่มตัวหลอกที่หลากหลายและกระจาย
        while decoysAdded < decoyCount && attempts < maxAttempts {
            let randomEmoji = availableEmojis.randomElement()!
            if !usedEmojis.contains(randomEmoji) {
                allEmojis.append(randomEmoji)
                usedEmojis.insert(randomEmoji)
                decoysAdded += 1
            }
            attempts += 1
        }
        
        // สุ่มตำแหน่งให้กระจาย - ใช้ Fisher-Yates shuffle algorithm
        var shuffled = allEmojis
        for i in stride(from: shuffled.count - 1, through: 1, by: -1) {
            let j = Int.random(in: 0...i)
            shuffled.swapAt(i, j)
        }
        
        return shuffled
    }
    
    func submitAnswer() -> Bool {
        let isCorrect = userAnswer == emojiSequence
        
        if isCorrect {
            score += 1
            
            if currentQuestion < totalQuestions {
                currentQuestion += 1
                generateNewSequence()
                return true // Continue to next question
            } else {
                // All questions completed
                isModeCompleted = true
                gamePhase = .result
                return false
            }
        } else {
            // Wrong answer - game over
            isGameOver = true
            gamePhase = .result
            return false
        }
    }
    
    func resetGame() {
        selectedMode = nil
        currentQuestion = 1
        score = 0
        emojiSequence = []
        userAnswer = []
        gamePhase = .home
        isGameOver = false
        isModeCompleted = false
    }
    
    func addToAnswer(_ emoji: String) {
        if !userAnswer.contains(emoji) {
            userAnswer.append(emoji)
        }
    }
    
    func removeFromAnswer(_ emoji: String) {
        userAnswer.removeAll { $0 == emoji }
    }
    
    func clearAnswer() {
        userAnswer = []
    }
}

