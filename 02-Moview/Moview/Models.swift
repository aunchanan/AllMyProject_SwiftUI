//
//  Models.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import Foundation

// MARK: - Actor Model
struct Actor {
    let name: String
    let imageName: String
}

// MARK: - Movie Model
struct Movie {
    let id = UUID()
    let title: String
    let subtitle: String
    let duration: String
    let genres: [String]
    let rating: String
    let votes: String
    let trailerURL: String
    let imageName: String
    let synopsis: String
    let cast: [Actor]
    let director: String
    let releaseYear: String
    let country: String
    let language: String
}
