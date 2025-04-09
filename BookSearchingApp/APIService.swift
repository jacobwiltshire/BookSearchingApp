//
//  APIService.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation

class APIService {
    func fetchBooks(query: String, completion: @escaping (Result<[Book], Error>) -> Void) {
        // Percent-encode the query so that spaces and special characters are handled.
        guard let escapedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://openlibrary.org/search.json?q=\(escapedQuery)") else {
            completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }
            
            // Print raw JSON for debugging.
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Raw JSON response: \(jsonString)")
            }
            
            do {
                let openLibraryResponse = try JSONDecoder().decode(OpenLibraryResponse.self, from: data)
                // Convert each OpenLibraryBook into your Book model.
                let books = openLibraryResponse.docs.map { $0.toBook() }
                completion(.success(books))
            } catch {
                print("Decoding error: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
