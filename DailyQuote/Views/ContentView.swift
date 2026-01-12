//
//  ContentView.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = QuoteViewModel()
    
    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            FavoritesView(viewModel: viewModel)
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }
        }
        .accentColor(Color(red: 0.4, green: 0.49, blue: 0.92))
    }
}

#Preview {
    ContentView()
}
