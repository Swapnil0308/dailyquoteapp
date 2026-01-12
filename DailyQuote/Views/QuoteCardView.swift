//
//  QuoteCardView.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import SwiftUI

struct QuoteCardView: View {
    let quote: Quote
    let showActions: Bool
    let onFavorite: (() -> Void)?
    let onShare: (() -> Void)?
    let onNewQuote: (() -> Void)?
    let isFavorite: Bool
    
    init(
        quote: Quote,
        showActions: Bool = true,
        isFavorite: Bool = false,
        onFavorite: (() -> Void)? = nil,
        onShare: (() -> Void)? = nil,
        onNewQuote: (() -> Void)? = nil
    ) {
        self.quote = quote
        self.showActions = showActions
        self.isFavorite = isFavorite
        self.onFavorite = onFavorite
        self.onShare = onShare
        self.onNewQuote = onNewQuote
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Quote Card
            VStack(spacing: 20) {
                Text(quote.text)
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                    .foregroundColor(Color(red: 0.18, green: 0.22, blue: 0.28))
                    .multilineTextAlignment(.center)
                    .italic()
                    .lineSpacing(8)
                
                Text("— \(quote.author)")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(30)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
            
            // Action Buttons
            if showActions {
                HStack(spacing: 15) {
                    // Favorite Button
                    Button(action: {
                        onFavorite?()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: isFavorite ? "heart.fill" : "heart")
                                .font(.system(size: 16, weight: .semibold))
                            Text("Favorite")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white)
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color(red: 0.4, green: 0.49, blue: 0.92), lineWidth: 2)
                        )
                    }
                    
                    // Share Button
                    Button(action: {
                        onShare?()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 16, weight: .semibold))
                            Text("Share")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white)
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color(red: 0.4, green: 0.49, blue: 0.92), lineWidth: 2)
                        )
                    }
                    
                    // New Quote Button
                    Button(action: {
                        onNewQuote?()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 16, weight: .semibold))
                            Text("New Quote")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 0.4, green: 0.49, blue: 0.92),
                                    Color(red: 0.46, green: 0.29, blue: 0.64)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .cornerRadius(15)
                    }
                }
            }
        }
    }
}

#Preview {
    QuoteCardView(
        quote: Quote(
            text: "The only way to do great work is to love what you do.",
            author: "Steve Jobs"
        ),
        isFavorite: false
    )
    .padding()
    .background(
        LinearGradient(
            gradient: Gradient(colors: [
                Color(red: 0.4, green: 0.49, blue: 0.92),
                Color(red: 0.46, green: 0.29, blue: 0.64)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    )
}
