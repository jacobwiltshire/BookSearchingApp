//
//  OpenLibraryModels.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation

// Represents the overall response from the API
struct OpenLibraryResponse: Codable {
    let docs: [OpenLibraryBook]
}

// This intermediate model directly matches the API's JSON structure.
struct OpenLibraryBook: Codable {
    let key: String?              // This is used as a unique identifier
    let title: String?
    let author_name: [String]?
    let publisher: [String]?
    let cover_i: Int?

    // Include additional properties if needed
}

// An extension to convert an OpenLibraryBook into your app's Book model.
extension OpenLibraryBook {
    func toBook() -> Book {
        return Book(
            id: key ?? UUID().uuidString,                       // Use the key if available; otherwise, generate a new ID.
            title: title ?? "No Title",
            authors: author_name ?? ["Unknown Author"],
            bookPublisher: publisher?.first ?? "Unknown Publisher", // Use the first publisher if available.
            coverId: cover_i,
            bookDescription: nil                                  // The search API might not have a description.
        )
    }
}
