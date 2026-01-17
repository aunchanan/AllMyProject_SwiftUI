//
//  ContentView.swift
//  EmojiBrain
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameState = GameState()
    
    var body: some View {
        Group {
            switch gameState.gamePhase {
            case .home:
                HomeView(gameState: gameState)
            case .memorize:
                MemorizeView(gameState: gameState)
            case .recall:
                RecallView(gameState: gameState)
            case .result:
                ResultView(gameState: gameState)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: gameState.gamePhase)
    }
}

#Preview {
    ContentView()
}
