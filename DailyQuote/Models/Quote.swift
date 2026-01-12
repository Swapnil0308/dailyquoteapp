//
//  Quote.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import Foundation

struct Quote: Codable, Identifiable, Equatable {
    let id: UUID
    let text: String
    let author: String
    let isFavorite: Bool
    
    init(id: UUID = UUID(), text: String, author: String, isFavorite: Bool = false) {
        self.id = id
        self.text = text
        self.author = author
        self.isFavorite = isFavorite
    }
    
    // Response structure from ZenQuotes API
    struct ZenQuoteResponse: Codable {
        let q: String  // quote text
        let a: String  // author
        let h: String? // HTML formatted quote
    }
    
    static func == (lhs: Quote, rhs: Quote) -> Bool {
        lhs.id == rhs.id
    }
}
