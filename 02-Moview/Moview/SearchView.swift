//
//  SearchView.swift
//  Moview
//
//  Created by USER922-52 on 25/10/2568 BE.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var filteredMovies: [Movie] = []
    @State private var bgColor: Color = .black
    
    var body: some View {
        ZStack {
            // Background with Blur + Gradient
            LinearGradient(
                colors: [bgColor, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Search Header
                VStack(spacing: 16) {
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        
                        TextField("Search movies...", text: $searchText)
                            .textFieldStyle(PlainTextFieldStyle())
                            .foregroundColor(.white)
                            .onChange(of: searchText) { newValue in
                                filterMovies()
                            }
                        
                        if !searchText.isEmpty {
                            Button(action: {
                                searchText = ""
                                filteredMovies = sampleMovies
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(.ultraThinMaterial)
                    .cornerRadius(25)
                    .padding(.horizontal)
                    
                    // Search Results Count
                    if !searchText.isEmpty {
                        HStack {
                            Text("\(filteredMovies.count) results found")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.top, 20)
                
                // Search Results
                if searchText.isEmpty {
                    // Empty State
                    VStack(spacing: 20) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundColor(.gray.opacity(0.5))
                        
                        Text("Search for movies")
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                        
                        Text("Type in the search bar to find your favorite movies")
                            .font(.body)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if filteredMovies.isEmpty {
                    // No Results State
                    VStack(spacing: 20) {
                        Image(systemName: "exclamationmark.magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundColor(.gray.opacity(0.5))
                        
                        Text("No results found")
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                        
                        Text("Try searching with different keywords")
                            .font(.body)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    // Search Results List
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredMovies, id: \.id) { movie in
                                MovieSearchCard(movie: movie)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                    }
                }
                
                Spacer()
            }
        }
        .onAppear {
            filteredMovies = sampleMovies
        }
    }
    
    private func filterMovies() {
        if searchText.isEmpty {
            filteredMovies = sampleMovies
        } else {
            filteredMovies = sampleMovies.filter { movie in
                movie.title.localizedCaseInsensitiveContains(searchText) ||
                movie.subtitle.localizedCaseInsensitiveContains(searchText) ||
                movie.genres.joined().localizedCaseInsensitiveContains(searchText) ||
                movie.cast.contains { $0.name.localizedCaseInsensitiveContains(searchText) }
            }
        }
    }
}


#Preview {
    SearchView()
}
