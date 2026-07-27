//
//  TMDBService.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import Foundation

final class TMDBService {
    private let apiKey = "3bb3e67969473d0cb4a48a0dd61af747"
    private let baseURL = "https://api.themoviedb.org/3"

    func fetchGenres() async throws -> [Genre] {
        let urlString = "\(baseURL)/genre/movie/list?api_key=\(apiKey)&language=en-US"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(GenreResponse.self, from: data)
        return response.genres
    }

    func fetchMovies(for genreID: Int) async throws -> [Movie] {
        let urlString = "\(baseURL)/discover/movie?api_key=\(apiKey)&sort_by=popularity.desc&with_genres=\(genreID)"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(MovieResponse.self, from: data)
        return response.results
    }
}
