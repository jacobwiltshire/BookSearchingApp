//
//  FavoritesViewModel.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation
import Combine

class FavoritesViewModel: ObservableObject {
    @Published var favorites: [Book] = []
    private var coreDataService = CoreDataService()
    
    // Load the favorites from Core Data.
    func fetchFavorites() {
        favorites = coreDataService.fetchFavorites()
    }
    
    // Toggle a favorite: if the book exists, remove it; if not, add it.
    func toggleFavorite(for book: Book) {
        if favorites.contains(where: { $0.id == book.id }) {
            coreDataService.deleteFavorite(book: book)
        } else {
            coreDataService.saveFavorite(book: book)
        }
        fetchFavorites()
    }
    
    // Check if a book is already favorited
    func isFavorite(_ book: Book) -> Bool {
        return favorites.contains(where: { $0.id == book.id })
    }
    
    // Delete a favorite given an index set, for swipe-to-delete actions.
    func deleteFavorites(at offsets: IndexSet) {
        offsets.forEach { index in
            let book = favorites[index]
            coreDataService.deleteFavorite(book: book)
        }
        fetchFavorites()
    }
}
