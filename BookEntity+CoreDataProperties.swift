//
//  BookEntity+CoreDataProperties.swift
//  BookSearchingApp
//
//  Created by Jacob Wiltshire on 4/7/25.
//
//

import Foundation
import CoreData

/*extension BookEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BookEntity> {
        return NSFetchRequest<BookEntity>(entityName: "BookEntity")
    }

    @NSManaged public var authors: String?
    @NSManaged public var bookDescription: String?
    @NSManaged public var bookPublisher: String?
    @NSManaged public var coverID: Int64
    @NSManaged public var coverImageURL: String?
    @NSManaged public var id: String?
    @NSManaged public var title: String?

}*/

extension BookEntity : Identifiable {}
