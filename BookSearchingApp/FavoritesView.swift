//
//  FavoritesView.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import SwiftUI

struct FavoritesView: View {
    @StateObject private var favoritesViewModel = FavoritesViewModel()

    var body: some View {
        NavigationView {
            List {
                ForEach(favoritesViewModel.favorites) { book in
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
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Favorites")
            .toolbar {
                EditButton()  // Provides an edit button to enable deletion
            }
            .onAppear {
                favoritesViewModel.fetchFavorites()
            }
        }
    }
    
    // Function to delete favorites via swipe-to-delete.
    func delete(at offsets: IndexSet) {
        favoritesViewModel.deleteFavorites(at: offsets)
    }
}


#Preview {
    FavoritesView()
}
