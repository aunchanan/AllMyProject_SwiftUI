//
//  ShowAnswerView.swift
//  GuessNumber77
//
//  Created by USER922-52 on 6/11/2568 BE.
//

import SwiftUI

// วิวพลุที่แสดงเมื่อทายถูก
struct ConfettiView: View {
    @State private var particles: [Particle] = []
    
    // ข้อมูลของแต่ละพลุ
    struct Particle: Identifiable {
        let id = UUID()
        var startX: CGFloat
        var startY: CGFloat
        var endX: CGFloat
        var endY: CGFloat
        var color: Color
        var size: CGFloat
        var rotation: Double
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    Circle()
                        .fill(particle.color)
                        .frame(width: particle.size, height: particle.size)
                        .position(x: particle.startX, y: particle.startY)
                        .rotationEffect(.degrees(particle.rotation))
                        .opacity(0.4)
                }
            }
            .onAppear {
                // จุดกลางหน้าจอ (จุดระเบิดพลุ)
                let centerX = geometry.size.width / 2
                let centerY = geometry.size.height / 2
                
                // สีพลุที่หลากหลาย
                let colors: [Color] = [
                    .red, .blue, .green, .yellow, .orange, 
                    .purple, .pink, .cyan, .mint, .indigo
                ]
                
                // สร้างพลุ 100 ตัว ระเบิดจากจุดกลาง
                particles = (0..<100).map { _ in
                    // สุ่มมุม 0-360 องศา (ระเบิดทุกทิศทาง)
                    let angle = Double.random(in: 0...(2 * Double.pi))
                    
                    // สุ่มระยะทางที่พลุจะไป (100-400 pixels)
                    let distance = CGFloat.random(in: 100...400)
                    
                    // คำนวณตำแหน่งปลายทาง
                    let endX = centerX + cos(angle) * distance
                    let endY = centerY + sin(angle) * distance
                    
                    return Particle(
                        startX: centerX,
                        startY: centerY,
                        endX: endX,
                        endY: endY,
                        color: colors.randomElement()!,
                        size: CGFloat.random(in: 6...20),
                        rotation: Double.random(in: 0...360)
                    )
                }
                
                // เริ่ม animation ให้พลุระเบิดกระจายออก
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    withAnimation(.easeOut(duration: 2.0)) {
                        for i in particles.indices {
                            particles[i].startX = particles[i].endX
                            particles[i].startY = particles[i].endY
                            particles[i].rotation += Double.random(in: 360...1080)
                        }
                    }
                }
            }
        }
    }
}

struct ShowAnswerView: View {
    // ตัวเลขที่ผู้ใช้ทาย
    let userGuess: Int
    
    // ตัวเลขที่สุ่มได้
    @State private var randomNumber: Int = 0
    
    // ควบคุมการแสดงพลุ
    @State private var showConfetti = false
    
    // ใช้สำหรับปิดหน้า
    @Environment(\.dismiss) var dismiss
    
    // เช็คว่าทายถูกหรือไม่
    var isCorrect: Bool {
        return userGuess == randomNumber
    }
    
    var body: some View {
        ZStack {
            // พื้นหลังสีมืด
            Color(red: 0.1, green: 0.05, blue: 0.2)
                .ignoresSafeArea()
            
            // แสดงพลุเมื่อทายถูก
            if isCorrect && showConfetti {
                ConfettiView()
                    .allowsHitTesting(false)
            }
            
            VStack(spacing: 30) {
                Text("The Answer is ...")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 40)
                
                // แสดงตัวเลขที่สุ่มได้
                Text("\(randomNumber)")
                    .font(.system(size: 100, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.vertical, 20)
                
                // แสดงผลลัพธ์
                if isCorrect {
                    Text("You Correct! ✨")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.green)
                } else {
                    Text("You Wrong! 💫")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.red)
                }
                
                Text("Your answer: \(userGuess)")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.top, 10)
                
                // ปุ่มกลับไปหน้าแรก
                Button("Back to Guess View") {
                    dismiss()
                }
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 40)
                .padding(.vertical, 15)
                .background(Color.purple)
                .cornerRadius(25)
                .padding(.top, 30)
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            // รีเซ็ต confetti
            showConfetti = false
            
            // สุ่มตัวเลข 1-10
            randomNumber = Int.random(in: 1...10)
            
            // ถ้าทายถูกให้แสดงพลุ
            if userGuess == randomNumber {
                showConfetti = true
            }
        }
    }
}

#Preview {
    ShowAnswerView(userGuess: 5)
}


