//
//  QuoteService.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import Foundation

class QuoteService {
    static let shared = QuoteService()
    
    private init() {}
    
    /// Fetches a random quote from ZenQuotes API
    func fetchRandomQuote() async throws -> Quote {
        // ZenQuotes free API endpoint for random quote
        let urlString = "https://zenquotes.io/api/random"
        
        guard let url = URL(string: urlString) else {
            throw QuoteServiceError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw QuoteServiceError.invalidResponse
        }
        
        let zenQuotes = try JSONDecoder().decode([Quote.ZenQuoteResponse].self, from: data)
        
        guard let firstQuote = zenQuotes.first else {
            throw QuoteServiceError.noQuoteFound
        }
        
        return Quote(
            text: firstQuote.q,
            author: firstQuote.a
        )
    }
    
    /// Fallback quotes in case API is unavailable
    func getFallbackQuote() -> Quote {
        let fallbackQuotes = [
            Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
            Quote(text: "Innovation distinguishes between a leader and a follower.", author: "Steve Jobs"),
            Quote(text: "Life is what happens when you're busy making other plans.", author: "John Lennon"),
            Quote(text: "The future belongs to those who believe in the beauty of their dreams.", author: "Eleanor Roosevelt"),
            Quote(text: "It is during our darkest moments that we must focus to see the light.", author: "Aristotle"),
            Quote(text: "Be yourself; everyone else is already taken.", author: "Oscar Wilde"),
            Quote(text: "The only impossible journey is the one you never begin.", author: "Tony Robbins"),
            Quote(text: "In the middle of difficulty lies opportunity.", author: "Albert Einstein"),
            Quote(text: "Success is not final, failure is not fatal: it is the courage to continue that counts.", author: "Winston Churchill"),
            Quote(text: "Believe you can and you're halfway there.", author: "Theodore Roosevelt")
        ]
        
        return fallbackQuotes.randomElement() ?? fallbackQuotes[0]
    }
}

enum QuoteServiceError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case noQuoteFound
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL provided"
        case .invalidResponse:
            return "Invalid response from server"
        case .noQuoteFound:
            return "No quote found in response"
        }
    }
}
