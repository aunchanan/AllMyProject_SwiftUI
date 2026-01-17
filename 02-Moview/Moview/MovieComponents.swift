//
//  MovieComponents.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import SwiftUI

// MARK: - Movie Search Card Component
struct MovieSearchCard: View {
    let movie: Movie
    @State private var bgColor: Color = .black
    
    var body: some View {
        HStack(spacing: 12) {
            // Movie Poster
            Image(movie.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 120)
                .cornerRadius(12)
                .clipped()
                .onAppear {
                    if let uiImage = UIImage(named: movie.imageName),
                       let dominant = uiImage.dominantColor() {
                        bgColor = Color(dominant)
                    }
                }
            
            // Movie Info
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                Text(movie.subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                
                // Genres
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(movie.genres.prefix(3), id: \.self) { genre in
                            Text(genre)
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.ultraThinMaterial)
                                .cornerRadius(8)
                        }
                    }
                }
                
                // Rating and Duration
                HStack(spacing: 16) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(movie.rating)
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .foregroundColor(.gray)
                            .font(.caption)
                        Text(movie.duration)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                }
            }
            
            Spacer()
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(bgColor.opacity(0.3), lineWidth: 1)
        )
    }
}

// MARK: - Movie Info Section Component
struct MovieInfoSection: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Synopsis
            VStack(alignment: .leading, spacing: 8) {
                Text("Synopsis")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text(movie.synopsis)
                    .font(.body)
                    .foregroundColor(.gray)
                    .lineSpacing(4)
            }
            
            // Main cast
            VStack(alignment: .leading, spacing: 8) {
                Text("Main Cast")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 12) {
                    ForEach(movie.cast, id: \.name) { actor in
                        HStack(spacing: 8) {
                            // Actor profile image
                            Image(actor.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.white.opacity(0.3), lineWidth: 1)
                                )
                            
                            Text(actor.name)
                                .font(.subheadline)
                                .foregroundColor(.white)
                            
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .cornerRadius(12)
                    }
                }
            }
            
            // Additional information
            VStack(alignment: .leading, spacing: 8) {
                Text("Additional Information")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                VStack(spacing: 12) {
                    HStack {
                        Text("Director:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text(movie.director)
                            .foregroundColor(.white)
                    }
                    
                    HStack {
                        Text("Release Year:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text(movie.releaseYear)
                            .foregroundColor(.white)
                    }
                    
                    HStack {
                        Text("Country:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text(movie.country)
                            .foregroundColor(.white)
                    }
                    
                    HStack {
                        Text("Language:")
                            .foregroundColor(.gray)
                        Spacer()
                        Text(movie.language)
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(12)
            }
        }
        .padding(.top, 20)
    }
}

// MARK: - Movie Header Component
struct MovieHeader: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Movie Title
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.title)
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                Text(movie.subtitle)
                    .font(.title3)
                    .foregroundColor(.gray)
            }
            
            // Categories and basic info (scrollable horizontally)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    Label(movie.duration, systemImage: "clock")
                        .labelStyle(.titleOnly)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.ultraThinMaterial)
                        .cornerRadius(20)
                    
                    ForEach(movie.genres, id: \.self) { tag in
                        Text(tag)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.ultraThinMaterial)
                            .cornerRadius(20)
                    }
                }
                .padding(.horizontal, 2)
            }
            
            // Rating and trailer button
            HStack(spacing: 20) {
                HStack(spacing: 5) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(movie.rating)
                        .foregroundColor(.white)
                    Text(movie.votes)
                        .foregroundColor(.gray)
                        .font(.caption)
                }
                
                Spacer()
                
                Button {
                    if let url = URL(string: movie.trailerURL) {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "play.circle")
                        Text("Watch Trailer")
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}

// MARK: - Movie Poster Component
struct MoviePoster: View {
    let movies: [Movie]
    @Binding var selectedMovieIndex: Int
    let onMovieChange: (String) -> Void
    
    var body: some View {
        VStack(spacing: 8) {
            // Movie poster (swipeable)
            TabView(selection: $selectedMovieIndex) {
                ForEach(Array(movies.enumerated()), id: \.element.id) { index, movie in
                    Image(movie.imageName)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(16)
                        .shadow(radius: 10)
                        .tag(index)
                        .onAppear {
                            onMovieChange(movie.imageName)
                        }
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .frame(height: 400)
            .onChange(of: selectedMovieIndex) { newIndex in
                let movie = movies[newIndex]
                onMovieChange(movie.imageName)
            }
            
            // Page indicators
            HStack(alignment: .center, spacing: 8) {
                ForEach(0..<movies.count, id: \.self) { index in
                    Circle()
                        .fill(index == selectedMovieIndex ? Color.white : Color.gray.opacity(0.5))
                        .frame(width: 8, height: 8)
                        .animation(.easeInOut(duration: 0.3), value: selectedMovieIndex)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
        }
    }
}
