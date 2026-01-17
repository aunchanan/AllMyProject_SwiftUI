//
//  TransactionRow.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// Component สำหรับแสดงรายการ Transaction แต่ละรายการ
struct TransactionRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // ไอคอนแสดงประเภทพร้อม gradient
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                transaction.type == .income 
                                    ? Color.green.opacity(0.2) 
                                    : Color.red.opacity(0.2),
                                transaction.type == .income 
                                    ? Color.green.opacity(0.1) 
                                    : Color.red.opacity(0.1)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                
                Image(systemName: transaction.type.icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(transaction.type == .income ? .green : .red)
            }
            
            // ข้อมูลรายการ
            VStack(alignment: .leading, spacing: 6) {
                Text(transaction.category)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                
                HStack(spacing: 6) {
                    Image(systemName: "clock")
                        .font(.system(size: 10))
                        .foregroundColor(.secondary.opacity(0.7))
                    Text(formatDate(transaction.date))
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.secondary)
                }
                
                if !transaction.note.isEmpty {
                    HStack(spacing: 6) {
                        Image(systemName: "note.text")
                            .font(.system(size: 10))
                            .foregroundColor(.secondary.opacity(0.7))
                        Text(transaction.note)
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
            }
            
            Spacer()
            
            // จำนวนเงิน
            VStack(alignment: .trailing, spacing: 4) {
                Text(formatCurrency(transaction.amount))
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundColor(transaction.type == .income ? .green : .red)
                
                Text(transaction.type.rawValue)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        Capsule()
                            .fill(
                                (transaction.type == .income ? Color.green : Color.red)
                                    .opacity(0.1)
                            )
                    )
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
    }
    
    /// แปลง Date เป็น String
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy, HH:mm"
        formatter.locale = Locale(identifier: "th_TH")
        return formatter.string(from: date)
    }
    
    /// แปลงตัวเลขเป็นรูปแบบสกุลเงิน
    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return "\(formatter.string(from: NSNumber(value: amount)) ?? "0.00") ฿"
    }
}

#Preview {
    List {
        TransactionRow(
            transaction: Transaction(
                type: .income,
                amount: 50000,
                category: "เงินเดือน",
                date: Date(),
                note: "เงินเดือนประจำเดือน"
            )
        )
        
        TransactionRow(
            transaction: Transaction(
                type: .expense,
                amount: 500,
                category: "อาหาร",
                date: Date(),
                note: "ข้าวเที่ยง"
            )
        )
    }
}

