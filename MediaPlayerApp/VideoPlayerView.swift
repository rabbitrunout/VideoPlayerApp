import SwiftUI
import AVKit

struct VideoPlayerView: View {
    let videoName: String

    var body: some View {
        if let path = Bundle.main.path(forResource: videoName.replacingOccurrences(of: ".m4v", with: ""), ofType: "m4v") {
            let player = AVPlayer(url: URL(fileURLWithPath: path))
            VideoPlayer(player: player)
                .onAppear {
                    player.play()
                }
                .onDisappear {
                    player.pause()
                }
        } else {
            Text("Video not found")
        }
    }
}


#Preview {
    VideoPlayerView(videoName: "BookTrailer.m4v") // замените на существующее имя видео
}

