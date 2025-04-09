//
//  BookModel.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation

struct Book: Identifiable, Codable {
    var id: String
    var title: String
    var authors: [String]
    var bookPublisher: String
    var coverId: Int?            // This is stored and then used to compute the URL.
    var bookDescription: String?
    
    // A computed property that builds the URL from the coverId.
    var coverImageURL: String? {
        guard let coverId = coverId else { return nil }
        return "https://covers.openlibrary.org/b/id/\(coverId)-L.jpg"
    }
}


