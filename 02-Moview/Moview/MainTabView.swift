//
//  MainTabView.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            // Background
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Main Content
                TabView(selection: $selectedTab) {
                    // Home Tab
                    MovieDetailView()
                        .tag(0)
                    
                    // Search Tab
                    SearchView()
                        .tag(1)
                    
                    // Notifications Tab
                    NotificationsView()
                        .tag(2)
                    
                    // Profile Tab
                    ProfileView()
                        .tag(3)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Custom Modern Tab Bar
                HStack(spacing: 0) {
                    ForEach(0..<4) { index in
                        TabBarButton(
                            index: index,
                            selectedTab: $selectedTab,
                            icon: getTabIcon(for: index),
                            title: getTabTitle(for: index)
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: -5)
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
        }
    }
    
    private func getTabIcon(for index: Int) -> String {
        switch index {
        case 0: return "house"
        case 1: return "magnifyingglass"
        case 2: return "bell"
        case 3: return "person"
        default: return "circle"
        }
    }
    
    private func getTabTitle(for index: Int) -> String {
        switch index {
        case 0: return "Home"
        case 1: return "Search"
        case 2: return "Alerts"
        case 3: return "Profile"
        default: return ""
        }
    }
}

struct TabBarButton: View {
    let index: Int
    @Binding var selectedTab: Int
    let icon: String
    let title: String
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedTab = index
            }
        }) {
            VStack(spacing: 4) {
                ZStack {
                    // Background circle for selected state
                    if selectedTab == index {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.yellow, .orange],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                            .shadow(color: .yellow.opacity(0.3), radius: 8, x: 0, y: 2)
                    }
                    
                    // Icon
                    Image(systemName: icon)
                        .font(.system(size: selectedTab == index ? 20 : 18, weight: .medium))
                        .foregroundColor(selectedTab == index ? .black : .gray)
                        .scaleEffect(selectedTab == index ? 1.1 : 1.0)
                }
                
                // Title
                Text(title)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(selectedTab == index ? .yellow : .gray)
                    .opacity(selectedTab == index ? 1.0 : 0.7)
            }
        }
        .buttonStyle(PlainButtonStyle())
        .frame(maxWidth: .infinity)
    }
}

// Placeholder views for other tabs
struct NotificationsView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: "bell")
                    .font(.system(size: 60))
                    .foregroundColor(.gray.opacity(0.5))
                
                Text("Notifications")
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                
                Text("No notifications yet")
                    .font(.body)
                    .foregroundColor(.gray)
            }
        }
    }
}

struct ProfileView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: "person")
                    .font(.system(size: 60))
                    .foregroundColor(.gray.opacity(0.5))
                
                Text("Profile")
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                
                Text("Profile settings coming soon")
                    .font(.body)
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    MainTabView()
}
