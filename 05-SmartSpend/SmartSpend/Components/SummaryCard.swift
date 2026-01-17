//
//  SummaryCard.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// Component สำหรับแสดงสรุปข้อมูลทางการเงิน
struct SummaryCard: View {
    let title: String
    let amount: Double
    let color: Color
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header with icon
            HStack(spacing: 10) {
                // Icon with gradient background
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [color.opacity(0.2), color.opacity(0.1)]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(color)
                }
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.secondary)
                
                Spacer()
            }
            
            // Amount
            Text(formatCurrency(amount))
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundColor(color)
                .padding(.top, 4)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: color.opacity(0.15), radius: 15, x: 0, y: 8)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        )
    }
    
    /// แปลงตัวเลขเป็นรูปแบบสกุลเงิน
    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        formatter.groupingSeparator = ","
        formatter.usesGroupingSeparator = true
        let formatted = formatter.string(from: NSNumber(value: amount)) ?? "0.00"
        return "\(formatted) ฿"
    }
}

#Preview {
    HStack {
        SummaryCard(
            title: "รายรับรวม",
            amount: 50000,
            color: .green,
            icon: "arrow.down.circle.fill"
        )
        
        SummaryCard(
            title: "รายจ่ายรวม",
            amount: 35000,
            color: .red,
            icon: "arrow.up.circle.fill"
        )
    }
    .padding()
}

