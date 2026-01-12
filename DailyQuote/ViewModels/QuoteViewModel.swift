//
//  QuoteViewModel.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import Foundation
import SwiftUI

@MainActor
class QuoteViewModel: ObservableObject {
    @Published var currentQuote: Quote?
    @Published var favorites: [Quote] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let quoteService = QuoteService.shared
    private let persistenceManager = PersistenceManager.shared
    
    init() {
        loadFavorites()
        Task {
            await fetchNewQuote()
        }
    }
    
    /// Fetch a new random quote
    func fetchNewQuote() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let quote = try await quoteService.fetchRandomQuote()
            currentQuote = quote
        } catch {
            // Use fallback quote if API fails
            currentQuote = quoteService.getFallbackQuote()
            errorMessage = "Using offline quote"
        }
        
        isLoading = false
    }
    
    /// Toggle favorite status for current quote
    func toggleFavorite() {
        guard let quote = currentQuote else { return }
        
        if isFavorite(quote) {
            removeFavorite(quote)
        } else {
            addFavorite(quote)
        }
    }
    
    /// Check if a quote is favorited
    func isFavorite(_ quote: Quote) -> Bool {
        favorites.contains { $0.id == quote.id }
    }
    
    /// Add a quote to favorites
    private func addFavorite(_ quote: Quote) {
        let favoriteQuote = Quote(
            id: quote.id,
            text: quote.text,
            author: quote.author,
            isFavorite: true
        )
        favorites.insert(favoriteQuote, at: 0)
        saveFavorites()
    }
    
    /// Remove a quote from favorites
    func removeFavorite(_ quote: Quote) {
        favorites.removeAll { $0.id == quote.id }
        saveFavorites()
    }
    
    /// Load favorites from persistence
    private func loadFavorites() {
        favorites = persistenceManager.loadFavorites()
    }
    
    /// Save favorites to persistence
    private func saveFavorites() {
        persistenceManager.saveFavorites(favorites)
    }
    
    /// Share quote text
    func shareQuote(_ quote: Quote) -> String {
        return "\"\(quote.text)\"\n\n— \(quote.author)"
    }
}
