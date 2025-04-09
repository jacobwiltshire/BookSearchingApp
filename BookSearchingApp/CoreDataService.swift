//
//  CoreDataService.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//

import Foundation
import CoreData

class CoreDataService {
    private var persistentContainer: NSPersistentContainer

    init() {
        persistentContainer = NSPersistentContainer(name: "BookModel")
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                print("Failed to load Core Data stack: \(error)")
            }
        }
    }

    func fetchFavorites() -> [Book] {
        let context = persistentContainer.viewContext
        let fetchRequest: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        do {
            let entities = try context.fetch(fetchRequest)
            return entities.map {
                Book(
                    id: $0.id ?? "",
                    title: $0.title ?? "",
                    authors: [$0.authors ?? ""],
                    bookPublisher: $0.bookPublisher ?? "",
                    coverId: Int($0.coverID), // This conversion now uses a larger type
                    bookDescription: $0.bookDescription
                )
            }
        } catch {
            return []
        }
    }


    func saveFavorite(book: Book) {
        let context = persistentContainer.viewContext
        
        // Debug: Ensure the entity description exists.
        guard let entity = NSEntityDescription.entity(forEntityName: "BookEntity", in: context) else {
            fatalError("Could not find entity description for BookEntity")
        }
        
        // Create a new BookEntity using the entity description.
        let bookEntity = BookEntity(entity: entity, insertInto: context)
        
        bookEntity.id = book.id
        bookEntity.title = book.title
        bookEntity.authors = book.authors.joined(separator: ", ")
        bookEntity.bookPublisher = book.bookPublisher
        if let coverId = book.coverId {
            bookEntity.coverID = Int64(coverId)
        }
        bookEntity.bookDescription = book.bookDescription

        do {
            try context.save()
        } catch {
            print("Failed to save book: \(error)")
        }
    }



    func deleteFavorite(book: Book) {
        let context = persistentContainer.viewContext
        let fetchRequest: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", book.id)
        do {
            let entities = try context.fetch(fetchRequest)
            for entity in entities {
                context.delete(entity)
            }
            try context.save()
            //context.reset() // This refreshes the context to remove stale objects.
            context.refreshAllObjects()

        } catch {
            print("Failed to delete book: \(error)")
        }
    }

}


