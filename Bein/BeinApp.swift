//
//  BeinApp.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import SwiftUI
import AVFoundation

@main
struct BeinApp: App {
    init() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session error: \(error.localizedDescription)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
