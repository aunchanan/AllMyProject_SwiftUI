//
//  UIImage+Extensions.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import UIKit

// MARK: - UIImage Extensions
extension UIImage {
    /// Extract dominant color from image by sampling and averaging colors
    func dominantColor() -> UIColor? {
        guard let cgImage = self.cgImage else { return nil }
        
        // Resize image to a smaller size for performance
        let size = CGSize(width: 50, height: 50)
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bytesPerPixel = 4
        let bytesPerRow = bytesPerPixel * Int(size.width)
        let bitsPerComponent = 8
        
        guard let context = CGContext(
            data: nil,
            width: Int(size.width),
            height: Int(size.height),
            bitsPerComponent: bitsPerComponent,
            bytesPerRow: bytesPerRow,
            space: colorSpace,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return nil }
        
        context.interpolationQuality = .low
        context.draw(cgImage, in: CGRect(origin: .zero, size: size))
        
        guard let pixelData = context.data else { return nil }
        
        let data = pixelData.bindMemory(to: UInt8.self, capacity: bytesPerRow * Int(size.height))
        
        // Sample pixels and calculate average color
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var pixelCount: CGFloat = 0
        
        // Sample every 5th pixel for better performance
        let step = 5
        for y in stride(from: 0, to: Int(size.height), by: step) {
            for x in stride(from: 0, to: Int(size.width), by: step) {
                let pixelIndex = (y * bytesPerRow) + (x * bytesPerPixel)
                red += CGFloat(data[pixelIndex]) / 255.0
                green += CGFloat(data[pixelIndex + 1]) / 255.0
                blue += CGFloat(data[pixelIndex + 2]) / 255.0
                pixelCount += 1
            }
        }
        
        guard pixelCount > 0 else { return nil }
        
        return UIColor(
            red: red / pixelCount,
            green: green / pixelCount,
            blue: blue / pixelCount,
            alpha: 1.0
        )
    }
}
