//
//  ContentView.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                Group {
                    if viewModel.isLoading {
                        ProgressView("Yükleniyor...")
                            .tint(.white)
                    } else if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.white)
                            .padding()
                    } else {
                        ScrollView {
                            LazyVStack(alignment: .leading, spacing: 28) {
                                ForEach(viewModel.genres.prefix(5)) { genre in
                                    VStack(alignment: .leading, spacing: 14) {
                                        Text(genre.name)
                                            .font(.title3)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal)

                                        ScrollView(.horizontal, showsIndicators: false) {
                                            HStack(spacing: 12) {
                                                ForEach(viewModel.moviesByGenre[genre.id] ?? []) { movie in
                                                    NavigationLink {
                                                        PlayerView(movie: movie)
                                                    } label: {
                                                        MovieCardView(movie: movie)
                                                    }
                                                    .buttonStyle(.plain)
                                                }
                                            }
                                            .padding(.horizontal)
                                        }
                                    }
                                }
                            }
                            .padding(.vertical)
                        }
                    }
                }
            }
            .navigationTitle("Filmler")
            .toolbarBackground(.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .task {
            await viewModel.loadData()
        }
    }
}

#Preview {
    ContentView()
}
