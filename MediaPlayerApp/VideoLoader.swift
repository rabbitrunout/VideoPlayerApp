import Foundation
import Combine
import AVFoundation
import UIKit

@MainActor
class VideoLoader: ObservableObject {
    @Published var videos: [Video] = []

    /// Загружает все видео из основного bundle
    func loadVideos() {
        Task {
            let fileManager = FileManager.default
            guard let bundlePath = Bundle.main.resourcePath else { return }

            do {
                let items = try fileManager.contentsOfDirectory(atPath: bundlePath)
                let videoFiles = items.filter { $0.hasSuffix(".mp4") || $0.hasSuffix(".m4v") }

                var loadedVideos: [Video] = []

                for file in videoFiles {
                    let name = (file as NSString).deletingPathExtension
                    let url = URL(fileURLWithPath: bundlePath).appendingPathComponent(file)

                    // Асинхронно получаем длительность и превью
                    async let duration = getVideoDuration(for: url)
                    async let thumbnail = generateThumbnail(for: url)

                    let video = Video(
                        name: name,
                        fileName: file,
                        thumbnail: await thumbnail,
                        duration: await duration
                    )

                    loadedVideos.append(video)
                }

                self.videos = loadedVideos

            } catch {
                print("❌ Ошибка при загрузке видео: \(error)")
            }
        }
    }

    /// Асинхронное получение длительности видео
    private func getVideoDuration(for url: URL) async -> String {
        let asset = AVURLAsset(url: url)
        do {
            let duration = try await asset.load(.duration)
            let seconds = Int(CMTimeGetSeconds(duration))
            return String(format: "%02d:%02d", seconds / 60, seconds % 60)
        } catch {
            print("⚠️ Не удалось получить длительность: \(error)")
            return "--:--"
        }
    }

    /// Асинхронное создание превью
    private func generateThumbnail(for url: URL) async -> UIImage? {
        let asset = AVURLAsset(url: url)
        let generator = AVAssetImageGenerator(asset: asset)
        generator.appliesPreferredTrackTransform = true

        return await withCheckedContinuation { continuation in
            let time = CMTime(seconds: 1, preferredTimescale: 600)
            generator.generateCGImageAsynchronously(for: time) { cgImage, _, error in
                if let cgImage {
                    continuation.resume(returning: UIImage(cgImage: cgImage))
                } else {
                    if let error { print("⚠️ Ошибка генерации превью: \(error.localizedDescription)") }
                    continuation.resume(returning: nil)
                }
            }
        }
    }

}
