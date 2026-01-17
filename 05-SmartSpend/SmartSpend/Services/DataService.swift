//
//  DataService.swift
//  SmartSpend
//
//  Created by USER922-52 on 17/1/2569 BE.
//

import Foundation

/// Service สำหรับจัดการการบันทึกและโหลดข้อมูล Transaction แบบ Local Storage ด้วย JSON
class DataService {
    /// ชื่อไฟล์สำหรับเก็บข้อมูล
    private let fileName = "transactions.json"
    
    /// Path ของเอกสารในเครื่อง
    private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    /// Path เต็มของไฟล์ JSON
    private var fileURL: URL {
        documentsDirectory.appendingPathComponent(fileName)
    }
    
    /// โหลดข้อมูล Transaction ทั้งหมดจากไฟล์ JSON
    /// - Returns: Array ของ Transaction หรือค่าว่างถ้าไม่มีข้อมูล
    func loadTransactions() -> [Transaction] {
        // ตรวจสอบว่าไฟล์มีอยู่หรือไม่
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }
        
        do {
            // อ่านข้อมูลจากไฟล์
            let data = try Data(contentsOf: fileURL)
            
            // Decode JSON เป็น Array ของ Transaction
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let transactions = try decoder.decode([Transaction].self, from: data)
            
            return transactions
        } catch {
            print("Error loading transactions: \(error.localizedDescription)")
            return []
        }
    }
    
    /// บันทึกข้อมูล Transaction ทั้งหมดลงไฟล์ JSON
    /// - Parameter transactions: Array ของ Transaction ที่ต้องการบันทึก
    /// - Returns: true ถ้าบันทึกสำเร็จ, false ถ้ามีข้อผิดพลาด
    @discardableResult
    func saveTransactions(_ transactions: [Transaction]) -> Bool {
        do {
            // Encode Array ของ Transaction เป็น JSON
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            encoder.outputFormatting = .prettyPrinted
            let data = try encoder.encode(transactions)
            
            // เขียนข้อมูลลงไฟล์
            try data.write(to: fileURL)
            
            return true
        } catch {
            print("Error saving transactions: \(error.localizedDescription)")
            return false
        }
    }
    
    /// ลบไฟล์ข้อมูล (สำหรับทดสอบหรือรีเซ็ต)
    func deleteDataFile() {
        try? FileManager.default.removeItem(at: fileURL)
    }
}

