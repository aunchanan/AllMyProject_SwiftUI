//
//  ExpenseChart.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// Component สำหรับแสดงกราฟสรุปรายจ่าย
struct ExpenseChart: View {
    let data: [(category: String, amount: Double)]
    let title: String
    let maxAmount: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack {
                Image(systemName: "chart.bar.xaxis")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.blue)
                
                Text(title)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            if data.isEmpty {
                // แสดงข้อความเมื่อไม่มีข้อมูล
                VStack(spacing: 12) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.secondary.opacity(0.5))
                    Text("ไม่มีข้อมูล")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 50)
            } else {
                // แสดงกราฟแบบ Bar Chart
                VStack(spacing: 16) {
                    ForEach(Array(data.prefix(5).enumerated()), id: \.element.category) { index, item in
                        ChartRow(
                            label: item.category,
                            amount: item.amount,
                            maxAmount: maxAmount,
                            index: index
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 10)
                .shadow(color: Color.black.opacity(0.04), radius: 5, x: 0, y: 2)
        )
    }
}

/// Component สำหรับแสดงแต่ละแถวของกราฟ
struct ChartRow: View {
    let label: String
    let amount: Double
    let maxAmount: Double
    let index: Int
    
    // สีสำหรับแต่ละแถว
    private var colors: [Color] {
        [
            Color(red: 0.9, green: 0.2, blue: 0.3),  // Red
            Color(red: 0.9, green: 0.5, blue: 0.2),  // Orange
            Color(red: 0.9, green: 0.7, blue: 0.1),  // Yellow-Orange
            Color(red: 0.3, green: 0.7, blue: 0.9),  // Blue
            Color(red: 0.5, green: 0.6, blue: 0.9)   // Purple-Blue
        ]
    }
    
    private var barColor: Color {
        colors[min(index, colors.count - 1)]
    }
    
    private var percentage: Double {
        guard maxAmount > 0 else { return 0 }
        return min(amount / maxAmount, 1.0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                // Category label
                Text(label)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                
                Spacer()
                
                // Amount
                Text(formatCurrency(amount))
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.secondary)
            }
            
            // Bar chart
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background bar
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 12)
                    
                    // Progress bar with gradient
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    barColor,
                                    barColor.opacity(0.7)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * percentage, height: 12)
                        .shadow(color: barColor.opacity(0.3), radius: 4, x: 0, y: 2)
                }
            }
            .frame(height: 12)
        }
    }
    
    /// แปลงตัวเลขเป็นรูปแบบสกุลเงิน
    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0
        return "\(formatter.string(from: NSNumber(value: amount)) ?? "0") ฿"
    }
}

#Preview {
    ExpenseChart(
        data: [
            ("อาหาร", 5000),
            ("ขนส่ง", 3000),
            ("ช้อปปิ้ง", 2000),
            ("ความบันเทิง", 1500)
        ],
        title: "รายจ่ายแยกตามหมวดหมู่",
        maxAmount: 5000
    )
    .padding()
}

