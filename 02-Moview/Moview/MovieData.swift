//
//  MovieData.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import Foundation

// MARK: - Sample Movie Data
let sampleMovies = [
    Movie(
        title: "Harry Potter 1",
        subtitle: "Harry Potter and the Sorcerer's Stone",
        duration: "2h 32m",
        genres: ["Action", "Thriller", "EN", "Adventure"],
        rating: "7.7/10",
        votes: "923k votes",
        trailerURL: "https://youtu.be/VyHV0BRtdxo?si=8EEZdxbx2a0GpwfM",
        imageName: "1",
        synopsis: "Harry Potter is a young boy who lives with his cruel relatives, the Dursleys. When he turns 11, he discovers he's a wizard and is invited to attend Hogwarts School of Witchcraft and Wizardry, a magical school. There he meets new friends and learns about the wizarding world, including facing the evil Lord Voldemort.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Alan Rickman", imageName: "alan_rickman"),
            Actor(name: "Maggie Smith", imageName: "maggie_smith")
        ],
        director: "Chris Columbus",
        releaseYear: "2001",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 2",
        subtitle: "Harry Potter and the Chamber of Secrets",
        duration: "2h 41m",
        genres: ["Fantasy", "Adventure", "EN", "Family"],
        rating: "7.4/10",
        votes: "856k votes",
        trailerURL: "https://youtu.be/1bq0qff4iF8",
        imageName: "2",
        synopsis: "Harry's second year at Hogwarts. The school is threatened by a mysterious creature hiding in the Chamber of Secrets. Several students are petrified, and Harry must uncover the truth about the Chamber of Secrets and the heir of Salazar Slytherin.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Kenneth Branagh", imageName: "kenneth_branagh"),
            Actor(name: "Jason Isaacs", imageName: "jason_isaacs")
        ],
        director: "Chris Columbus",
        releaseYear: "2002",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 3",
        subtitle: "Harry Potter and the Prisoner of Azkaban ",
        duration: "2h 22m",
        genres: ["Dark Fantasy", "Crime", "EN", "Teen Adventure"],
        rating: "7.9/10",
        votes: "745k votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "3",
        synopsis: "Harry's third year at Hogwarts. Sirius Black, accused of killing Harry's parents, has escaped from Azkaban prison and is hunting Harry. Harry must learn the truth about his parents and face his deepest fears.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Gary Oldman", imageName: "gary_oldman"),
            Actor(name: "David Thewlis", imageName: "gary_oldman") // Using placeholder image
        ],
        director: "Alfonso Cuarón",
        releaseYear: "2004",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 4",
        subtitle: "Harry Potter and the Goblet of Fire",
        duration: "2h 37m",
        genres: ["Sword & Sorcery", "Mystery", "EN", "Teen Adventure"],
        rating: "7.7/10",
        votes: "732k votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "4",
        synopsis: "Harry's fourth year at Hogwarts. Hogwarts hosts the Triwizard Tournament, a dangerous competition between three wizarding schools. Harry is mysteriously chosen as Hogwarts' champion and must face dangerous tasks.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Brendan Gleeson", imageName: "brendan_gleeson"),
            Actor(name: "Ralph Fiennes", imageName: "ralph_fiennes")
        ],
        director: "Mike Newell",
        releaseYear: "2005",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 5",
        subtitle: "Harry Potter and the Order of the Phoenix",
        duration: "2h 18m",
        genres: ["Dark Fantasy", "Action", "EN", "Teen Adventure"],
        rating: "7.5/10",
        votes: "681k votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "5",
        synopsis: "Harry's fifth year at Hogwarts. The Ministry of Magic denies Voldemort's return and appoints Dolores Umbridge as the new strict headmaster. Harry and his friends must fight against the oppressive system and prepare for the coming war.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Imelda Staunton", imageName: "imelda_staunton"),
            Actor(name: "Helena Bonham Carter", imageName: "helena_bonham_carter")
        ],
        director: "David Yates",
        releaseYear: "2007",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 6",
        subtitle: "Harry Potter and the Half-Blood Prince ",
        duration: "2h 33m",
        genres: ["Fantasy", "Action", "EN", "Teen Adventure"],
        rating: "7.6/10",
        votes: "641k votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "6",
        synopsis: "Harry's sixth year at Hogwarts. Dumbledore teaches Harry about Voldemort's past and the hidden Horcruxes. Harry must find the remaining Horcruxes to destroy Voldemort, while relationships between friends become more complex.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Michael Gambon", imageName: "michael_gambon"),
            Actor(name: "Jim Broadbent", imageName: "jim_broadbent")
        ],
        director: "David Yates",
        releaseYear: "2009",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 7.1",
        subtitle: "Harry Potter and the Deathly Hallows:  1",
        duration: "2h 26m",
        genres: ["Dark Fantasy", "Super Natural Fantasy", "EN", "Teen Adventure"],
        rating: "7.7/10",
        votes: "645k votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "7.1",
        synopsis: "Harry's seventh year. Harry, Ron, and Hermione leave Hogwarts to search for the remaining Horcruxes. They must evade Death Eaters and discover the truth about the Deathly Hallows, while the wizarding world falls under Voldemort's control.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Ralph Fiennes", imageName: "ralph_fiennes"),
            Actor(name: "Helena Bonham Carter", imageName: "helena_bonham_carter")
        ],
        director: "David Yates",
        releaseYear: "2010",
        country: "United Kingdom",
        language: "English"
    ),
    Movie(
        title: "Harry Potter 7.2",
        subtitle: "Harry Potter and the Deathly Hallows:  2",
        duration: "2h 10m",
        genres: ["Dark Fantasy", "Sword & Sorcery", "EN", "Teen Adventure"],
        rating: "8.1/10",
        votes: "1M votes",
        trailerURL: "https://youtu.be/EXeTwQWrcwY",
        imageName: "7.2",
        synopsis: "The finale of the Harry Potter series. Harry returns to Hogwarts for the final confrontation with Voldemort. A great battle between Death Eaters and Dumbledore's army ensues, and Harry must face the ultimate truth about himself and Voldemort.",
        cast: [
            Actor(name: "Daniel Radcliffe", imageName: "daniel_radcliffe"),
            Actor(name: "Emma Watson", imageName: "emma_watson"),
            Actor(name: "Rupert Grint", imageName: "rupert_grint"),
            Actor(name: "Ralph Fiennes", imageName: "ralph_fiennes"),
            Actor(name: "Alan Rickman", imageName: "alan_rickman")
        ],
        director: "David Yates",
        releaseYear: "2011",
        country: "United Kingdom",
        language: "English"
    )
]
