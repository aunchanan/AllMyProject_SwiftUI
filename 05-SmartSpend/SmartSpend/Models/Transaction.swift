//
//  Transaction.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import Foundation

/// Model สำหรับเก็บข้อมูลรายการทางการเงิน
struct Transaction: Identifiable, Codable, Equatable {
    /// ID ของรายการ (UUID)
    let id: UUID
    
    /// ประเภทของรายการ (รายรับหรือรายจ่าย)
    let type: TransactionType
    
    /// จำนวนเงิน
    let amount: Double
    
    /// หมวดหมู่
    let category: String
    
    /// วันที่
    let date: Date
    
    /// หมายเหตุ
    let note: String
    
    /// Initializer เริ่มต้น
    init(id: UUID = UUID(), type: TransactionType, amount: Double, category: String, date: Date, note: String) {
        self.id = id
        self.type = type
        self.amount = amount
        self.category = category
        self.date = date
        self.note = note
    }
}

/// Extension สำหรับหมวดหมู่ที่ใช้บ่อย
extension Transaction {
    /// หมวดหมู่รายรับที่ใช้บ่อย
    static let incomeCategories = [
        "เงินเดือน",
        "โบนัส",
        "เงินออม",
        "ดอกเบี้ย",
        "รายได้อื่นๆ"
    ]
    
    /// หมวดหมู่รายจ่ายที่ใช้บ่อย
    static let expenseCategories = [
        "อาหาร",
        "เครื่องดื่ม",
        "ขนส่ง",
        "ช้อปปิ้ง",
        "ความบันเทิง",
        "สุขภาพ",
        "การศึกษา",
        "บิล/ค่าสาธารณูปโภค",
        "อื่นๆ"
    ]
}

