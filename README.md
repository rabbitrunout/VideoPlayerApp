# 🎵📽️ MediaPlayerApp  
**An educational iOS project built with SwiftUI and AVFoundation**

---

## 🧩 Overview  
**MediaPlayerApp** is a student project designed to demonstrate how to handle multimedia (video and audio) in an iOS application using **SwiftUI**, **AVFoundation**, **Combine**, and the latest **async/await** APIs.  

The app allows users to:
- Browse and play bundled **videos** and **audio** files  
- View video **thumbnails** and **duration**  
- Listen to audio tracks with simple playback controls  
- Share videos using the iOS **ShareSheet**  

---

## ⚙️ Tech Stack  
| Category | Technology |
|-----------|-------------|
| **Language** | Swift 6 |
| **UI Framework** | SwiftUI |
| **Multimedia Framework** | AVFoundation |
| **Reactive Layer** | Combine |
| **Asynchronous Operations** | async / await |
| **Architecture** | MVVM (Model–View–ViewModel) |
| **Compatibility** | iOS 17 – iOS 18 |

---

## 📂 Project Structure  

| File | Purpose |
|------|----------|
| `VideoLoader.swift` | Asynchronous loading of video files, generating thumbnails and durations |
| `AudioLoader.swift` | Asynchronous loading of audio files and calculating durations |
| `VideoListView.swift` | Displays a list of videos with previews and duration |
| `AudioListView.swift` | Displays a list of audio files with icons and duration |
| `VideoPlayerView.swift` | Handles video playback with `AVPlayer` |
| `AudioPlayerView.swift` | Handles audio playback with `AVAudioPlayer` |
| `ShareSheet.swift` | Uses `UIActivityViewController` for file sharing |

---

## 🚀 Key Features  

- ✅ Asynchronous loading using `Task` and `await`  
- ✅ Modern API usage (`AVURLAsset`, `load(.duration)`)  
- ✅ Automatic thumbnail generation for videos  
- ✅ Real-time data updates via `Combine`  
- ✅ Integrated iOS Share Sheet  
- ✅ Clean and minimal SwiftUI interface  

---

## 🎓 Educational Goals  

This project demonstrates:
- Working with **multimedia** content on iOS  
- Implementing **async/await** in Swift  
- Using **Combine** for reactive data binding  
- Adapting to **modern AVFoundation APIs** (iOS 18+)  
- Structuring SwiftUI projects using **MVVM architecture**  

---

## 🧠 Concepts Covered  

- `AVPlayer` and `AVAudioPlayer` setup and lifecycle  
- `AVURLAsset` for duration and metadata loading  
- Generating asynchronous video thumbnails  
- Swift concurrency (`Task`, `await`, `withCheckedContinuation`)  
- Interfacing SwiftUI with UIKit components (ShareSheet)  

---

## 📱 Future Improvements  

- Add playback progress indicators  
- Combine both media types under one “Media Hub” view  
- Support sorting and searching of files  
- Add playback history or resume position tracking  
- Introduce a neon-themed interface for a modern aesthetic  

---

## 👩‍💻 Author  

**Irina Safronova**  
Mobile & Web Developer Student at triOS College  
📍 Toronto, Canada  
🎓 Graduation: May 2026  

---

## 🏫 Project Type  
**Academic / Educational Project**  
Developed as part of coursework to demonstrate skills in **SwiftUI**, **Combine**, and **AVFoundation** development.

---

© 2025 Irina Safronova — For educational use only.
