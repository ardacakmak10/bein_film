//
//  Movie.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import Foundation

struct Movie: Identifiable, Decodable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case posterPath = "poster_path"
    }
}

extension Movie {
    static let preview = Movie(
        id: 1,
        title: "Sample Movie",
        overview: "Preview overview",
        posterPath: "/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg"
    )
}
