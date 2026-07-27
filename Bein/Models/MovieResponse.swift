//
//  MovieResponse.swift
//  Bein
//
//  Created by Arda Çakmak on 13.07.2026.
//

import Foundation

struct MovieResponse: Decodable {
    let results: [Movie]
}
