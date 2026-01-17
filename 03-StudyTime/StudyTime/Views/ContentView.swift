//
//  ContentView.swift
//  StudyTime
//
//  Created by USER922-52 on 22/10/2568 BE.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = PomodoroTimerViewModel()

    var body: some View {
        NavigationStack {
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
                
                TimerView(vm: vm)
            }
            .navigationTitle("Study Timer")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink("History") {
                        HistoryView()
                    }
                    .foregroundColor(.white)
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink("Settings") {
                        SettingsView(vm: vm)
                    }
                    .foregroundColor(.white)
                }
            }
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
