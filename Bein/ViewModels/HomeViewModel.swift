//
//  HomeViewModel.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var genres: [Genre] = []
    @Published var moviesByGenre: [Int: [Movie]] = [:]
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service = TMDBService()
    
    func loadData() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let genres = try await service.fetchGenres()
            self.genres = genres
            
            for genre in genres.prefix(5) {
                let movies = try await service.fetchMovies(for: genre.id)
                moviesByGenre[genre.id] = movies
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
