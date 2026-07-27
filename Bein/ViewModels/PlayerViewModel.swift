//
//  PlayerViewModel.swift
//  Bein
//
//  Created by Arda Çakmak on 16.07.2026.
//

import Foundation
import AVFoundation
import Combine

final class PlayerViewModel: ObservableObject {
    let title: String
    let overview: String
    let player: AVPlayer

    init(movie: Movie) {
        self.title = movie.title
        self.overview = movie.overview
        self.player = AVPlayer(
            url: URL(string: "https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8")!
        )
    }

    func play() {
        player.play()
    }

    func pause() {
        player.pause()
    }
}
