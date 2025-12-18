import SwiftUI

struct AnimatedSineWave: View {
    let result: GaitResult
    let width: CGFloat
    let height: CGFloat
    let progress: Double // 0.0 to 1.0 for drawing animation
    let isRewinding: Bool
    
    var body: some View {
        let values = [result.value1, result.value2, result.value3, result.value4]
        let path = SineWaveGenerator.createWavePath(
            values: values,
            width: width,
            height: height
        )
        
        path
            .trim(from: 0, to: isRewinding ? 1 - progress : progress)
            .stroke(
                LinearGradient(
                    colors: [.blue, .purple, .pink],
                    startPoint: .leading,
                    endPoint: .trailing
                ),
                style: StrokeStyle(lineWidth: 1.5, lineCap: .round)
            )
            .opacity(0.6) // Added opacity so overlapping waves are visible
    }
}
