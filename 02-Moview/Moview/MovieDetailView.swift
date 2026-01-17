//
//  MovieDetailView.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import SwiftUI
import UIKit

struct MovieDetailView: View {
    @State private var bgColor: Color = .black
    @State private var selectedMovieIndex: Int = 0
    
    private var currentMovie: Movie {
        sampleMovies[selectedMovieIndex]
    }
    
    private func updateBackgroundColor(for imageName: String) {
        if let uiImage = UIImage(named: imageName),
           let dominant = uiImage.dominantColor() {
            withAnimation(.easeInOut(duration: 0.5)) {
                bgColor = Color(dominant)
            }
        }
    }
    
    var body: some View {
        ZStack {
            // Background with Blur + Gradient
            LinearGradient(
                colors: [bgColor, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Movie Header
                    MovieHeader(movie: currentMovie)
                    
                    // Movie Poster
                    MoviePoster(
                        movies: sampleMovies,
                        selectedMovieIndex: $selectedMovieIndex,
                        onMovieChange: updateBackgroundColor
                    )
                    
                    // Movie Info Section
                    MovieInfoSection(movie: currentMovie)
                    
                    Spacer(minLength: 100) // Add bottom spacing to avoid being covered by Tab Bar
                }
                .padding()
            }
        }
        .onAppear {
            updateBackgroundColor(for: currentMovie.imageName)
        }
    }
}

#Preview {
    MovieDetailView()
}
