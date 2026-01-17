//
//  TransactionListView.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// หน้าจอแสดงรายการ Transaction ทั้งหมด พร้อม Swipe to Delete
struct TransactionListView: View {
    @ObservedObject var viewModel: TransactionViewModel
    @State private var selectedFilter: TransactionFilter = .all
    
    /// Enum สำหรับกรอง Transaction
    enum TransactionFilter: String, CaseIterable {
        case all = "ทั้งหมด"
        case income = "รายรับ"
        case expense = "รายจ่าย"
        
        var type: TransactionType? {
            switch self {
            case .all:
                return nil
            case .income:
                return .income
            case .expense:
                return .expense
            }
        }
    }
    
    var filteredTransactions: [Transaction] {
        if let type = selectedFilter.type {
            return viewModel.transactions(for: type)
        }
        return viewModel.transactions
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                if filteredTransactions.isEmpty {
                    // แสดงข้อความเมื่อไม่มีข้อมูล
                    VStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .fill(Color.blue.opacity(0.1))
                                .frame(width: 100, height: 100)
                            
                            Image(systemName: "list.bullet.rectangle")
                                .font(.system(size: 50, weight: .light))
                                .foregroundColor(.blue.opacity(0.6))
                        }
                        
                        VStack(spacing: 8) {
                            Text("ไม่มีรายการ")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                                .foregroundColor(.primary)
                            
                            Text("แตะปุ่ม + เพื่อเพิ่มรายการใหม่")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                    }
                } else {
                    VStack(spacing: 0) {
                        // Filter Picker
                        VStack(spacing: 12) {
                            Picker("กรอง", selection: $selectedFilter) {
                                ForEach(TransactionFilter.allCases, id: \.self) { filter in
                                    Text(filter.rawValue).tag(filter)
                                }
                            }
                            .pickerStyle(.segmented)
                            .padding(.horizontal, 20)
                            .padding(.top, 8)
                        }
                        .background(Color(.systemGroupedBackground))
                        
                        // List
                        List {
                            ForEach(filteredTransactions) { transaction in
                                TransactionRow(transaction: transaction)
                                    .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                                    .listRowBackground(Color.clear)
                                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                        // ปุ่มลบ
                                        Button(role: .destructive) {
                                            withAnimation(.spring()) {
                                                viewModel.deleteTransaction(transaction)
                                            }
                                        } label: {
                                            Label("ลบ", systemImage: "trash.fill")
                                        }
                                    }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("รายการทั้งหมด")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    TransactionListView(viewModel: TransactionViewModel())
}

