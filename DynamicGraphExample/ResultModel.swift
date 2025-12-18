import Foundation

// Model to store 4 values for each second
struct GaitResult: Identifiable {
    let id = UUID()
    let timestamp: Double // Second in the video (0, 1, 2, ...)
    let value1: Double
    let value2: Double
    let value3: Double
    let value4: Double
}

// Sample data generator for testing
extension GaitResult {
    static func generateSampleData(duration: Int = 30) -> [GaitResult] {
        (0..<duration).map { second in
            GaitResult(
                timestamp: Double(second),
                value1: Double.random(in: 0.5...1.5),
                value2: Double.random(in: 0.3...1.2),
                value3: Double.random(in: 0.4...1.3),
                value4: Double.random(in: 0.6...1.4)
            )
        }
    }
}
