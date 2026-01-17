//
//  TransactionType.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import Foundation

/// Enum สำหรับกำหนดประเภทของรายการทางการเงิน
enum TransactionType: String, Codable, CaseIterable {
    case income = "รายรับ"
    case expense = "รายจ่าย"
    
    /// สีสำหรับแสดงผล (เขียวสำหรับรายรับ, แดงสำหรับรายจ่าย)
    var color: String {
        switch self {
        case .income:
            return "green"
        case .expense:
            return "red"
        }
    }
    
    /// สัญลักษณ์สำหรับแสดงผล
    var icon: String {
        switch self {
        case .income:
            return "arrow.down.circle.fill"
        case .expense:
            return "arrow.up.circle.fill"
        }
    }
}

