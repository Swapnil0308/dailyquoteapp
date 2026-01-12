//
//  PersistenceManager.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import Foundation

class PersistenceManager {
    static let shared = PersistenceManager()
    
    private let favoritesKey = "savedFavorites"
    private let userDefaults = UserDefaults.standard
    
    private init() {}
    
    /// Save favorites to UserDefaults
    func saveFavorites(_ favorites: [Quote]) {
        if let encoded = try? JSONEncoder().encode(favorites) {
            userDefaults.set(encoded, forKey: favoritesKey)
        }
    }
    
    /// Load favorites from UserDefaults
    func loadFavorites() -> [Quote] {
        guard let data = userDefaults.data(forKey: favoritesKey),
              let favorites = try? JSONDecoder().decode([Quote].self, from: data) else {
            return []
        }
        return favorites
    }
    
    /// Clear all favorites
    func clearFavorites() {
        userDefaults.removeObject(forKey: favoritesKey)
    }
}
