//
//  TransactionViewModel.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import Foundation
import SwiftUI
import Combine

/// ViewModel สำหรับจัดการข้อมูล Transaction ทั้งหมด
class TransactionViewModel: ObservableObject {
    /// Array ของ Transaction ทั้งหมด
    @Published var transactions: [Transaction] = []
    
    /// Service สำหรับจัดการข้อมูล
    private let dataService = DataService()
    
    /// Initializer - โหลดข้อมูลเมื่อเริ่มต้น
    init() {
        loadTransactions()
    }
    
    /// โหลดข้อมูล Transaction จาก Local Storage
    func loadTransactions() {
        transactions = dataService.loadTransactions()
        // เรียงลำดับจากวันที่ล่าสุดก่อน
        sortTransactions()
    }
    
    /// เรียงลำดับ Transaction จากวันที่ล่าสุดก่อน
    private func sortTransactions() {
        transactions.sort { $0.date > $1.date }
    }
    
    /// เพิ่ม Transaction ใหม่
    /// - Parameter transaction: Transaction ที่ต้องการเพิ่ม
    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
        // เรียงลำดับจากวันที่ล่าสุดก่อน
        sortTransactions()
        // บันทึกข้อมูลอัตโนมัติ
        saveTransactions()
    }
    
    /// ลบ Transaction
    /// - Parameter transaction: Transaction ที่ต้องการลบ
    func deleteTransaction(_ transaction: Transaction) {
        transactions.removeAll { $0.id == transaction.id }
        // บันทึกข้อมูลอัตโนมัติ
        saveTransactions()
    }
    
    /// บันทึกข้อมูล Transaction ทั้งหมดลง Local Storage
    private func saveTransactions() {
        _ = dataService.saveTransactions(transactions)
    }
    
    /// คำนวณยอดรายรับรวม
    var totalIncome: Double {
        transactions
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }
    
    /// คำนวณยอดรายจ่ายรวม
    var totalExpense: Double {
        transactions
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }
    
    /// คำนวณยอดคงเหลือ (รายรับ - รายจ่าย)
    var balance: Double {
        totalIncome - totalExpense
    }
    
    /// ข้อมูลสำหรับแสดงกราฟรายจ่ายแยกตามหมวดหมู่
    var expenseByCategory: [(category: String, amount: Double)] {
        let expenseTransactions = transactions.filter { $0.type == .expense }
        
        // จัดกลุ่มตามหมวดหมู่และรวมยอดเงิน
        let grouped = Dictionary(grouping: expenseTransactions) { $0.category }
        
        return grouped
            .map { (category: $0.key, amount: $0.value.reduce(0) { $0 + $1.amount }) }
            .sorted { $0.amount > $1.amount }
    }
    
    /// ข้อมูลสำหรับแสดงกราฟรายจ่ายรายเดือน (12 เดือนล่าสุด)
    var expenseByMonth: [(month: String, amount: Double)] {
        let expenseTransactions = transactions.filter { $0.type == .expense }
        
        // จัดกลุ่มตามเดือน
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: expenseTransactions) { transaction in
            let components = calendar.dateComponents([.year, .month], from: transaction.date)
            return calendar.date(from: components) ?? transaction.date
        }
        
        // สร้างข้อมูล 12 เดือนล่าสุด
        var monthlyData: [Date: Double] = [:]
        let now = Date()
        
        for i in 0..<12 {
            if let monthDate = calendar.date(byAdding: .month, value: -i, to: now) {
                let monthKey = calendar.date(from: calendar.dateComponents([.year, .month], from: monthDate)) ?? monthDate
                let transactionsForMonth = grouped[monthKey] ?? []
                monthlyData[monthKey] = transactionsForMonth.reduce(0) { $0 + $1.amount }
            }
        }
        
        // แปลงเป็น Array และเรียงลำดับ
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        formatter.locale = Locale(identifier: "th_TH")
        
        return monthlyData
            .map { (month: formatter.string(from: $0.key), amount: $0.value) }
            .sorted { $0.month > $1.month }
    }
    
    /// Filter Transaction ตามประเภท
    /// - Parameter type: ประเภทที่ต้องการกรอง
    /// - Returns: Array ของ Transaction ที่ตรงกับประเภท
    func transactions(for type: TransactionType?) -> [Transaction] {
        guard let type = type else {
            return transactions
        }
        return transactions.filter { $0.type == type }
    }
}

