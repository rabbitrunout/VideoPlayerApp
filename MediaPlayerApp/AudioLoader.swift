import Foundation
import Combine
import AVFoundation

@MainActor
class AudioLoader: ObservableObject {
    @Published var audioFiles: [AudioFile] = []

    func loadAudioFiles() {
        Task {
            let fileManager = FileManager.default
            guard let bundlePath = Bundle.main.resourcePath else { return }

            do {
                let items = try fileManager.contentsOfDirectory(atPath: bundlePath)
                let audioFiles = items.filter { $0.hasSuffix(".mp3") || $0.hasSuffix(".wav") }

                var loadedAudio: [AudioFile] = []

                for file in audioFiles {
                    let name = (file as NSString).deletingPathExtension
                    let url = URL(fileURLWithPath: bundlePath).appendingPathComponent(file)
                    let duration = await getAudioDuration(for: url)

                    loadedAudio.append(AudioFile(name: name, fileName: file, duration: duration))
                }

                self.audioFiles = loadedAudio

            } catch {
                print("❌ Ошибка при загрузке аудио: \(error)")
            }
        }
    }

    private func getAudioDuration(for url: URL) async -> String {
        let asset = AVURLAsset(url: url)
        do {
            let duration = try await asset.load(.duration)
            let seconds = Int(CMTimeGetSeconds(duration))
            return String(format: "%02d:%02d", seconds / 60, seconds % 60)
        } catch {
            print("⚠️ Не удалось получить длительность аудио: \(error)")
            return "--:--"
        }
    }
}
