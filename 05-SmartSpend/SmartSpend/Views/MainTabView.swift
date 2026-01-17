//
//  MainTabView.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// หน้าจอหลักที่ใช้ TabView สำหรับ Navigate ระหว่างหน้าต่างๆ
struct MainTabView: View {
    @StateObject private var viewModel = TransactionViewModel()
    @State private var showingAddTransaction = false
    
    var body: some View {
        TabView {
            DashboardView(viewModel: viewModel)
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar.fill")
                }
            
            TransactionListView(viewModel: viewModel)
                .tabItem {
                    Label("รายการ", systemImage: "list.bullet")
                }
        }
        .overlay(alignment: .bottomTrailing) {
            // Floating Action Button สำหรับเพิ่ม Transaction
            Button(action: {
                showingAddTransaction = true
            }) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.blue,
                                    Color.blue.opacity(0.8)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 64, height: 64)
                        .shadow(color: Color.blue.opacity(0.4), radius: 20, x: 0, y: 10)
                        .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
                    
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .padding(.trailing, 24)
            .padding(.bottom, 100) // ปรับตำแหน่งให้อยู่เหนือ Tab Bar
            .scaleEffect(showingAddTransaction ? 0.9 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: showingAddTransaction)
        }
        .sheet(isPresented: $showingAddTransaction) {
            AddTransactionView(viewModel: viewModel)
        }
    }
}

#Preview {
    MainTabView()
}

