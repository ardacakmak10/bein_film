//
//  MovieCardViewModel.swift
//  Bein
//
//  Created by Arda Çakmak on 16.07.2026.
//

import Foundation
import Combine

final class MovieCardViewModel: ObservableObject {
    let title: String
    let posterURL: URL?

    init(movie: Movie) {
        self.title = movie.title

        if let posterPath = movie.posterPath {
            self.posterURL = URL(string: "https://image.tmdb.org/t/p/w185\(posterPath)")
        } else {
            self.posterURL = nil
        }
    }
}
