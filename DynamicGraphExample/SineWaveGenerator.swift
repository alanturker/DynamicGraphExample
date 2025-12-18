import SwiftUI

struct SineWaveGenerator {
    // Generate a sine wave path from 4 values
    static func createWavePath(
        values: [Double],
        width: CGFloat,
        height: CGFloat,
        amplitude: CGFloat = 40
    ) -> Path {
        var path = Path()
        
        let points = 100 // Smooth curve points
        let centerY = height / 2
        
        // Use 4 values to create varied wave
        let freq1 = values[0]
        let freq2 = values[1]
        let phase1 = values[2]
        let phase2 = values[3]
        
        for i in 0...points {
            let x = CGFloat(i) / CGFloat(points) * width
            let progress = Double(i) / Double(points)
            
            // Combine multiple sine waves for organic look
            let wave1 = sin(progress * .pi * 2 * freq1 + phase1)
            let wave2 = sin(progress * .pi * 4 * freq2 + phase2) * 0.3
            let y = centerY + CGFloat(wave1 + wave2) * amplitude
            
            if i == 0 {
                path.move(to: CGPoint(x: x, y: y))
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
        }
        
        return path
    }
}
