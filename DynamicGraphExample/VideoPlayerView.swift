import SwiftUI
import AVKit

struct VideoPlayerView: View {
    let videoURL: URL
    @Binding var currentTime: Double
    
    @State private var player: AVPlayer?
    @State private var timeObserver: Any?
    
    var body: some View {
        VideoPlayer(player: player)
            .onAppear {
                setupPlayer()
            }
            .onDisappear {
                cleanup()
            }
    }
    
    func setupPlayer() {
        player = AVPlayer(url: videoURL)
        
        // Observe time updates
        let interval = CMTime(seconds: 0.1, preferredTimescale: 600)
        timeObserver = player?.addPeriodicTimeObserver(
            forInterval: interval,
            queue: .main
        ) { time in
            currentTime = time.seconds
        }
        
        player?.play()
    }
    
    func cleanup() {
        if let observer = timeObserver {
            player?.removeTimeObserver(observer)
        }
        player?.pause()
        player = nil
    }
}
