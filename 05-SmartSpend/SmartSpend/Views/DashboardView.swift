//
//  DashboardView.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// หน้าจอ Dashboard แสดงสรุปรายรับ รายจ่าย และยอดคงเหลือ พร้อมกราฟ
struct DashboardView: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Summary Cards
                        VStack(spacing: 16) {
                            // ยอดคงเหลือ
                            SummaryCard(
                                title: "ยอดคงเหลือ",
                                amount: viewModel.balance,
                                color: viewModel.balance >= 0 ? .blue : .red,
                                icon: "creditcard.fill"
                            )
                            
                            // รายรับและรายจ่าย
                            HStack(spacing: 16) {
                                SummaryCard(
                                    title: "รายรับรวม",
                                    amount: viewModel.totalIncome,
                                    color: .green,
                                    icon: "arrow.down.circle.fill"
                                )
                                
                                SummaryCard(
                                    title: "รายจ่ายรวม",
                                    amount: viewModel.totalExpense,
                                    color: .red,
                                    icon: "arrow.up.circle.fill"
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    
                    // กราฟรายจ่ายแยกตามหมวดหมู่
                    if !viewModel.expenseByCategory.isEmpty {
                        let expenseByCategory = viewModel.expenseByCategory
                        let maxExpenseCategory = expenseByCategory.first?.amount ?? 1
                        
                        ExpenseChart(
                            data: expenseByCategory,
                            title: "รายจ่ายแยกตามหมวดหมู่",
                            maxAmount: maxExpenseCategory
                        )
                        .padding(.horizontal)
                    }
                    
                    // กราฟรายจ่ายรายเดือน
                    if !viewModel.expenseByMonth.isEmpty {
                        let expenseByMonth = viewModel.expenseByMonth
                        let maxExpenseMonth = expenseByMonth.map { $0.amount }.max() ?? 1
                        
                        ExpenseChart(
                            data: expenseByMonth.map { (category: $0.month, amount: $0.amount) },
                            title: "รายจ่ายรายเดือน",
                            maxAmount: maxExpenseMonth
                        )
                        .padding(.horizontal)
                    }
                    
                    // สถิติเพิ่มเติม
                    if !viewModel.transactions.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Image(systemName: "chart.line.uptrend.xyaxis")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.blue)
                                
                                Text("สถิติ")
                                    .font(.system(size: 18, weight: .bold, design: .rounded))
                                    .foregroundColor(.primary)
                            }
                            .padding(.horizontal, 20)
                            
                            VStack(spacing: 12) {
                                StatRow(
                                    icon: "list.bullet",
                                    label: "จำนวนรายการทั้งหมด",
                                    value: "\(viewModel.transactions.count) รายการ"
                                )
                                
                                Divider()
                                    .padding(.horizontal, 16)
                                
                                StatRow(
                                    icon: "arrow.down.circle.fill",
                                    label: "รายการรายรับ",
                                    value: "\(viewModel.transactions.filter { $0.type == .income }.count) รายการ",
                                    color: .green
                                )
                                
                                Divider()
                                    .padding(.horizontal, 16)
                                
                                StatRow(
                                    icon: "arrow.up.circle.fill",
                                    label: "รายการรายจ่าย",
                                    value: "\(viewModel.transactions.filter { $0.type == .expense }.count) รายการ",
                                    color: .red
                                )
                            }
                            .padding(20)
                            .background(
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(Color(.systemBackground))
                                    .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 10)
                                    .shadow(color: Color.black.opacity(0.04), radius: 5, x: 0, y: 2)
                            )
                            .padding(.horizontal, 20)
                        }
                        .padding(.bottom, 20)
                    }
                    }
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

/// Component สำหรับแสดงสถิติแต่ละแถว
struct StatRow: View {
    let icon: String
    let label: String
    let value: String
    var color: Color = .blue
    
    var body: some View {
        HStack(spacing: 14) {
            // Icon
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(color)
                .frame(width: 32, height: 32)
                .background(
                    Circle()
                        .fill(color.opacity(0.1))
                )
            
            // Label and value
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    DashboardView(viewModel: TransactionViewModel())
}

