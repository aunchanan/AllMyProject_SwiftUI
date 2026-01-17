//
//  ContentView.swift
//  GuessNumber77
//
//  Created by USER922-52 on 6/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    // ตัวแปรเก็บตัวเลข
    @State private var counter = 1
    
    // ตัวแปรควบคุมแสดงหน้า ShowAnswerView
    @State private var isShowAnswer = false
    
    var body: some View {
        ZStack {
            // พื้นหลังสีมืด
            Color(red: 0.1, green: 0.05, blue: 0.2)
                .ignoresSafeArea()
            
            VStack {
                // แสดงตัวเลขที่เลือก
                Text("\(counter)")
                    .font(.system(size: 150, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.bottom, 30)
                
                // ปุ่มเพิ่มและลดตัวเลข
                HStack(spacing: 20) {
                    // ปุ่มเพิ่ม (+)
                    Button("+") {
                        if counter < 10 {
                            counter += 1
                        }
                    }
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 100, height: 70)
                    .background(Color.blue)
                    .cornerRadius(15)
                    
                    // ปุ่มลด (-)
                    Button("-") {
                        if counter > 1 {
                            counter -= 1
                        }
                    }
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 100, height: 70)
                    .background(Color.pink)
                    .cornerRadius(15)
                }
                
                Spacer()
                    .frame(height: 50)
                
                // ปุ่มแสดงคำตอบ
                Button("Show Answer") {
                    isShowAnswer = true
                }
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 40)
                .padding(.vertical, 15)
                .background(Color.purple)
                .cornerRadius(25)
            }
            .padding()
        }
        // แสดงหน้า ShowAnswerView เมื่อกดปุ่ม
        .fullScreenCover(isPresented: $isShowAnswer) {
            ShowAnswerView(userGuess: counter)
        }
    }
}

#Preview {
    ContentView()
}
