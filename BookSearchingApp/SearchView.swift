//
//  SearchView.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var searchViewModel = SearchViewModel()
    @StateObject private var favoritesViewModel = FavoritesViewModel()

    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                TextField("Search books", text: $searchViewModel.query)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onSubmit {
                        searchViewModel.searchBooks()
                    }
                    .padding([.horizontal, .top])
                
                if searchViewModel.isLoading {
                    ProgressView().padding()
                } else if let errorMessage = searchViewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding([.horizontal, .top])
                } else if !searchViewModel.books.isEmpty {
                    List(searchViewModel.books) { book in
                        HStack {
                            if let coverURL = book.coverImageURL, let url = URL(string: coverURL) {
                                AsyncImage(url: url) { image in
                                    image.resizable()
                                        .scaledToFit()
                                        .frame(width: 50, height: 75)
                                } placeholder: {
                                    ProgressView()
                                }
                            }
                            VStack(alignment: .leading) {
                                Text(book.title)
                                    .font(.headline)
                                Text(book.authors.joined(separator: ", "))
                                    .font(.subheadline)
                            }
                            Spacer()
                            // Favorite button (heart icon)
                            Button(action: {
                                favoritesViewModel.toggleFavorite(for: book)
                            }) {
                                Image(systemName: favoritesViewModel.isFavorite(book) ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                                    .imageScale(.large)
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                        .padding(.vertical, 5)
                    }
                } else if searchViewModel.hasSearched && searchViewModel.books.isEmpty {
                    Text("No books found.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    Spacer()
                }
                Spacer()
            }
            .navigationTitle("Book Search")
            .onAppear {
                // Refresh favorites, in case they changed.
                favoritesViewModel.fetchFavorites()
            }
        }
    }
}



#Preview {
    SearchView()
}
