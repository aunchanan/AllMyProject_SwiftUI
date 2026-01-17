//
//  AddTransactionView.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import SwiftUI

/// หน้าจอสำหรับเพิ่ม Transaction ใหม่
struct AddTransactionView: View {
    @ObservedObject var viewModel: TransactionViewModel
    @Environment(\.dismiss) var dismiss
    
    // ข้อมูลที่กรอก
    @State private var selectedType: TransactionType = .expense
    @State private var amountText: String = ""
    @State private var selectedCategory: String = ""
    @State private var selectedDate: Date = Date()
    @State private var note: String = ""
    
    // Validation
    @State private var showingError: Bool = false
    @State private var errorMessage: String = ""
    
    // หมวดหมู่ที่ใช้ได้
    private var availableCategories: [String] {
        selectedType == .income 
            ? Transaction.incomeCategories 
            : Transaction.expenseCategories
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                Form {
                    // ประเภทรายการ
                    Section {
                        Picker("ประเภท", selection: $selectedType) {
                            ForEach(TransactionType.allCases, id: \.self) { type in
                                HStack {
                                    Image(systemName: type.icon)
                                    Text(type.rawValue)
                                }
                                .tag(type)
                            }
                        }
                        .pickerStyle(.segmented)
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                        .onChange(of: selectedType) { _, _ in
                            // Reset หมวดหมู่เมื่อเปลี่ยนประเภท
                            if !availableCategories.contains(selectedCategory) {
                                selectedCategory = ""
                            }
                        }
                    } header: {
                        Label("ประเภท", systemImage: "tag.fill")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    
                    // จำนวนเงิน
                    Section {
                        HStack {
                            Text("฿")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.secondary)
                            
                            TextField("0.00", text: $amountText)
                                .keyboardType(.decimalPad)
                                .font(.system(size: 18, weight: .medium, design: .rounded))
                        }
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    } header: {
                        Label("จำนวนเงิน", systemImage: "banknote.fill")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    
                    // หมวดหมู่
                    Section {
                        Picker("หมวดหมู่", selection: $selectedCategory) {
                            Text("เลือกหมวดหมู่")
                                .foregroundColor(.secondary)
                                .tag("")
                            ForEach(availableCategories, id: \.self) { category in
                                Text(category).tag(category)
                            }
                        }
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    } header: {
                        Label("หมวดหมู่", systemImage: "folder.fill")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    
                    // วันที่
                    Section {
                        DatePicker(
                            "วันที่",
                            selection: $selectedDate,
                            displayedComponents: [.date, .hourAndMinute]
                        )
                        .datePickerStyle(.compact)
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    } header: {
                        Label("วันที่", systemImage: "calendar")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    
                    // หมายเหตุ
                    Section {
                        TextField("หมายเหตุ (ไม่บังคับ)", text: $note, axis: .vertical)
                            .lineLimit(3...6)
                            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    } header: {
                        Label("หมายเหตุ", systemImage: "note.text")
                            .font(.system(size: 15, weight: .semibold))
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("เพิ่มรายการ")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("ยกเลิก") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("บันทึก") {
                        saveTransaction()
                    }
                    .fontWeight(.semibold)
                }
            }
            .alert("ข้อผิดพลาด", isPresented: $showingError) {
                Button("ตกลง", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
        }
    }
    
    /// ตรวจสอบความถูกต้องและบันทึก Transaction
    private func saveTransaction() {
        // ตรวจสอบจำนวนเงิน
        guard !amountText.isEmpty else {
            showError("กรุณากรอกจำนวนเงิน")
            return
        }
        
        // แปลงจำนวนเงินเป็นตัวเลข
        let cleanedAmount = amountText.replacingOccurrences(of: ",", with: "")
        guard let amount = Double(cleanedAmount), amount > 0 else {
            showError("กรุณากรอกจำนวนเงินเป็นตัวเลขที่ถูกต้อง")
            return
        }
        
        // ตรวจสอบหมวดหมู่
        guard !selectedCategory.isEmpty else {
            showError("กรุณาเลือกหมวดหมู่")
            return
        }
        
        // สร้าง Transaction ใหม่
        let newTransaction = Transaction(
            type: selectedType,
            amount: amount,
            category: selectedCategory,
            date: selectedDate,
            note: note.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        
        // เพิ่ม Transaction
        viewModel.addTransaction(newTransaction)
        
        // ปิดหน้าจอ
        dismiss()
    }
    
    /// แสดงข้อความ error
    private func showError(_ message: String) {
        errorMessage = message
        showingError = true
    }
}

#Preview {
    AddTransactionView(viewModel: TransactionViewModel())
}

