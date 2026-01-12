//
//  FavoritesView.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import SwiftUI

struct FavoritesView: View {
    @ObservedObject var viewModel: QuoteViewModel
    @State private var quoteToShare: Quote?
    @State private var showShareSheet = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background Gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.4, green: 0.49, blue: 0.92),
                        Color(red: 0.46, green: 0.29, blue: 0.64)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Title
                    HStack {
                        Text("Favorites")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        if !viewModel.favorites.isEmpty {
                            Text("\(viewModel.favorites.count)")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.white.opacity(0.2))
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                    
                    // Content
                    if viewModel.favorites.isEmpty {
                        // Empty State
                        VStack(spacing: 20) {
                            Image(systemName: "star")
                                .font(.system(size: 64))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text("No favorites yet")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Text("Start favoriting quotes to see them here")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.white.opacity(0.8))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        // Favorites List
                        ScrollView {
                            LazyVStack(spacing: 15) {
                                ForEach(viewModel.favorites) { quote in
                                    FavoriteQuoteCard(
                                        quote: quote,
                                        onShare: {
                                            quoteToShare = quote
                                            showShareSheet = true
                                        },
                                        onDelete: {
                                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                viewModel.removeFavorite(quote)
                                            }
                                        }
                                    )
                                    .transition(.asymmetric(
                                        insertion: .scale.combined(with: .opacity),
                                        removal: .scale.combined(with: .opacity)
                                    ))
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showShareSheet) {
                if let quote = quoteToShare {
                    ShareSheet(items: [viewModel.shareQuote(quote)])
                }
            }
        }
    }
}

struct FavoriteQuoteCard: View {
    let quote: Quote
    let onShare: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Quote Text
            Text(quote.text)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(Color(red: 0.18, green: 0.22, blue: 0.28))
                .lineSpacing(4)
            
            // Author and Actions
            HStack {
                Text("— \(quote.author)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                
                Spacer()
                
                // Share Button
                Button(action: onShare) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                        .padding(8)
                        .background(Color(red: 0.4, green: 0.49, blue: 0.92).opacity(0.1))
                        .cornerRadius(8)
                }
                
                // Delete Button
                Button(action: onDelete) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(8)
                }
            }
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    FavoritesView(viewModel: QuoteViewModel())
}
