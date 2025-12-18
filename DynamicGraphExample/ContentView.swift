//
//  ContentView.swift
//  DynamicGraphExample
//
//  Created by Turker Alan on 17.12.2025.
//

import SwiftUI

struct ContentView: View {
    var exampleVideoURL: URL {
        URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4")!
    }
    var body: some View {
        GaitAnalysisView(
            videoURL: exampleVideoURL,
            results: exampleGaitResults
        )
    }
    
    var exampleGaitResults: [GaitResult] {
        [
            // Second 0-5: Walking starts
            GaitResult(timestamp: 0, value1: 0.5, value2: 0.8, value3: 0.6, value4: 0.9),
            GaitResult(timestamp: 1, value1: 0.6, value2: 0.9, value3: 0.7, value4: 1.0),
            GaitResult(timestamp: 2, value1: 0.8, value2: 1.1, value3: 0.9, value4: 1.2),
            GaitResult(timestamp: 3, value1: 0.9, value2: 1.2, value3: 1.0, value4: 1.3),
            GaitResult(timestamp: 4, value1: 1.0, value2: 1.3, value3: 1.1, value4: 1.4),
            
            // Second 5-10: Steady pace
            GaitResult(timestamp: 5, value1: 1.1, value2: 1.3, value3: 1.2, value4: 1.4),
            GaitResult(timestamp: 6, value1: 1.2, value2: 1.4, value3: 1.3, value4: 1.5),
            GaitResult(timestamp: 7, value1: 1.2, value2: 1.4, value3: 1.2, value4: 1.4),
            GaitResult(timestamp: 8, value1: 1.3, value2: 1.5, value3: 1.3, value4: 1.5),
            GaitResult(timestamp: 9, value1: 1.2, value2: 1.4, value3: 1.2, value4: 1.4),
            
            // Second 10-15: Peak activity
            GaitResult(timestamp: 10, value1: 1.4, value2: 1.5, value3: 1.4, value4: 1.6),
            GaitResult(timestamp: 11, value1: 1.5, value2: 1.6, value3: 1.5, value4: 1.7),
            GaitResult(timestamp: 12, value1: 1.5, value2: 1.7, value3: 1.6, value4: 1.8),
            GaitResult(timestamp: 13, value1: 1.4, value2: 1.6, value3: 1.5, value4: 1.7),
            GaitResult(timestamp: 14, value1: 1.5, value2: 1.6, value3: 1.5, value4: 1.6),
            
            // Second 15-20: Maintaining pace
            GaitResult(timestamp: 15, value1: 1.3, value2: 1.5, value3: 1.4, value4: 1.5),
            GaitResult(timestamp: 16, value1: 1.2, value2: 1.4, value3: 1.3, value4: 1.4),
            GaitResult(timestamp: 17, value1: 1.3, value2: 1.4, value3: 1.3, value4: 1.5),
            GaitResult(timestamp: 18, value1: 1.2, value2: 1.3, value3: 1.2, value4: 1.4),
            GaitResult(timestamp: 19, value1: 1.1, value2: 1.3, value3: 1.2, value4: 1.3),
            
            // Second 20-25: Slowing down
            GaitResult(timestamp: 20, value1: 1.0, value2: 1.2, value3: 1.1, value4: 1.2),
            GaitResult(timestamp: 21, value1: 0.9, value2: 1.1, value3: 1.0, value4: 1.1),
            GaitResult(timestamp: 22, value1: 0.8, value2: 1.0, value3: 0.9, value4: 1.0),
            GaitResult(timestamp: 23, value1: 0.7, value2: 0.9, value3: 0.8, value4: 0.9),
            GaitResult(timestamp: 24, value1: 0.6, value2: 0.8, value3: 0.7, value4: 0.8),
            
            // Second 25-30: Coming to stop
            GaitResult(timestamp: 25, value1: 0.5, value2: 0.7, value3: 0.6, value4: 0.7),
            GaitResult(timestamp: 26, value1: 0.4, value2: 0.6, value3: 0.5, value4: 0.6),
            GaitResult(timestamp: 27, value1: 0.3, value2: 0.5, value3: 0.4, value4: 0.5),
            GaitResult(timestamp: 28, value1: 0.2, value2: 0.4, value3: 0.3, value4: 0.4),
            GaitResult(timestamp: 29, value1: 0.1, value2: 0.3, value3: 0.2, value4: 0.3),
        ]
    }
}

#Preview {
    ContentView()
}
