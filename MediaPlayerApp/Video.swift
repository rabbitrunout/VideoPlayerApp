import SwiftUI

struct Video: Identifiable {
    let id = UUID()
    let name: String
    let fileName: String
    let thumbnail: UIImage?
    let duration: String
}
