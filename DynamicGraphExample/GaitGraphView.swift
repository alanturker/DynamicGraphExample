import SwiftUI

struct GaitGraphView: View {
    let results: [GaitResult]
    let currentTime: Double
    let graphHeight: CGFloat = 150
    
    @State private var previousTime: Double = 0
    
    var isRewinding: Bool {
        currentTime < previousTime
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black.opacity(0.8))
                
                // Decorative wave patterns (top and bottom like reference)
                VStack(spacing: 0) {
                    DecorativeWaves()
                        .frame(height: 20)
                    Spacer()
                    DecorativeWaves()
                        .frame(height: 20)
                }
                
                // Main graph area - ALL waves overlaid on full width
                ZStack {
                    ForEach(visibleResults) { result in
                        let animationProgress = calculateProgress(for: result)
                        
                        AnimatedSineWave(
                            result: result,
                            width: geometry.size.width - 40, // Full width minus padding
                            height: graphHeight,
                            progress: animationProgress,
                            isRewinding: isRewinding
                        )
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .frame(height: graphHeight)
        .onChange(of: currentTime) { _, newValue in
            previousTime = newValue
        }
    }
    
    // Get results up to current time
    var visibleResults: [GaitResult] {
        let currentSecond = Int(floor(currentTime))
        return results.filter { $0.timestamp <= Double(currentSecond) }
    }
    
    // Calculate animation progress for each wave
    func calculateProgress(for result: GaitResult) -> Double {
        let currentSecond = currentTime
        let resultSecond = result.timestamp
        
        if currentSecond >= resultSecond + 1 {
            return 1.0 // Fully drawn
        } else if currentSecond >= resultSecond {
            return currentTime - resultSecond // Drawing in progress
        } else {
            return 0.0 // Not yet visible
        }
    }
}

// Decorative wave pattern like in reference image
struct DecorativeWaves: View {
    var body: some View {
        Canvas { context, size in
            let path = Path { p in
                p.move(to: CGPoint(x: 0, y: size.height / 2))
                
                for i in 0...20 {
                    let x = CGFloat(i) / 20 * size.width
                    let y = size.height / 2 + sin(CGFloat(i) * 0.8) * (size.height / 3)
                    p.addLine(to: CGPoint(x: x, y: y))
                }
            }
            
            context.stroke(
                path,
                with: .color(.blue.opacity(0.3)),
                lineWidth: 1.5
            )
        }
    }
}
