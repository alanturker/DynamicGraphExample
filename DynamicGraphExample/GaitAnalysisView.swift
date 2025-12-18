import SwiftUI

struct GaitAnalysisView: View {
    let videoURL: URL
    let results: [GaitResult]
    
    @State private var currentTime: Double = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Video Player
            VideoPlayerView(
                videoURL: videoURL,
                currentTime: $currentTime
            )
            .frame(height: 300)
            
            // Graph
            GaitGraphView(
                results: results,
                currentTime: currentTime
            )
            .padding()
        }
        .background(Color.black)
    }
}

// Preview
struct GaitAnalysisView_Previews: PreviewProvider {
    static var previews: some View {
        GaitAnalysisView(
            videoURL: URL(string: "https://example.com/video.mp4")!,
            results: GaitResult.generateSampleData(duration: 30)
        )
    }
}
