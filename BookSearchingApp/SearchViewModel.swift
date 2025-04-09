//
//  SearchViewModel.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation

class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasSearched = false  // New flag

    private var apiService = APIService()

    func searchBooks() {
        guard !query.isEmpty else { return }
        hasSearched = true
        isLoading = true
        apiService.fetchBooks(query: query) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let books):
                    self?.books = books
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

