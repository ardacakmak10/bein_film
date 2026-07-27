//
//  PlayerView.swift
//  Bein
//
//  Created by Arda Çakmak on 14.07.2026.
//

import SwiftUI
import AVKit

struct PlayerView: View {
    @StateObject private var viewModel: PlayerViewModel

    init(movie: Movie) {
        _viewModel = StateObject(wrappedValue: PlayerViewModel(movie: movie))
    }

    init() {
        _viewModel = StateObject(wrappedValue: PlayerViewModel(movie: .preview))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VideoPlayer(player: viewModel.player)
                .frame(height: 240)
                .onAppear {
                    viewModel.play()
                }

            Text(viewModel.title)
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal)

            Text(viewModel.overview)
                .font(.body)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            Spacer()
        }
        .navigationTitle(viewModel.title)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            viewModel.pause()
        }
    }
}

#Preview {
    NavigationStack {
        PlayerView()
    }
}
