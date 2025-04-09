//
//  BookEntity+CoreDataClass.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//
//

import Foundation
import CoreData

@objc(BookEntity)
public class BookEntity: NSManagedObject {
    // This class can remain empty if you're using extensions for properties.
}

extension BookEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BookEntity> {
        return NSFetchRequest<BookEntity>(entityName: "BookEntity")
    }

    @NSManaged public var id: String?
    @NSManaged public var title: String?
    @NSManaged public var authors: String?
    @NSManaged public var bookPublisher: String?
    @NSManaged public var coverID: Int64  // Must be declared as @NSManaged
    @NSManaged public var bookDescription: String?
}
