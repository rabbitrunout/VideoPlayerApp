//
//  ShareSheet.swift
//  MediaPlayerApp
//
//  Created by Irina Saf on 2025-11-04.
//


import SwiftUI
import UIKit

struct ShareSheet: UIViewControllerRepresentable {
    var activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: nil)

        // Exclude less relevant options to prioritize Messages & Photos
        controller.excludedActivityTypes = [
            .addToReadingList,
            .assignToContact,
            .openInIBooks,
            .print
        ]

        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}



#Preview {
    ShareSheet(activityItems: ["Example file"])
}

