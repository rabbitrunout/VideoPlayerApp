import SwiftUI

struct AudioFile: Identifiable {
    let id = UUID()
    let name: String
    let fileName: String
    let duration: String
}
