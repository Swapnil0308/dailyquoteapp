//
//  HomeView.swift
//  DailyQuote
//
//  Created on 1/12/26.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: QuoteViewModel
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
                    Text("Daily Quote")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.top, 20)
                        .padding(.bottom, 30)
                    
                    // Content
                    if viewModel.isLoading && viewModel.currentQuote == nil {
                        ProgressView()
                            .scaleEffect(1.5)
                            .tint(.white)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else if let quote = viewModel.currentQuote {
                        QuoteCardView(
                            quote: quote,
                            isFavorite: viewModel.isFavorite(quote),
                            onFavorite: {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    viewModel.toggleFavorite()
                                }
                            },
                            onShare: {
                                showShareSheet = true
                            },
                            onNewQuote: {
                                Task {
                                    await viewModel.fetchNewQuote()
                                }
                            }
                        )
                        .padding(20)
                        .transition(.scale.combined(with: .opacity))
                    } else {
                        VStack(spacing: 20) {
                            Image(systemName: "quote.bubble")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.7))
                            
                            Text("No quote available")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.white.opacity(0.7))
                            
                            Button(action: {
                                Task {
                                    await viewModel.fetchNewQuote()
                                }
                            }) {
                                Text("Try Again")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(red: 0.4, green: 0.49, blue: 0.92))
                                    .padding(.horizontal, 30)
                                    .padding(.vertical, 12)
                                    .background(Color.white)
                                    .cornerRadius(20)
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    
                    // Error Message
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top, 10)
                            .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showShareSheet) {
                if let quote = viewModel.currentQuote {
                    ShareSheet(items: [viewModel.shareQuote(quote)])
                }
            }
        }
    }
}

// Share Sheet for iOS
struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    HomeView(viewModel: QuoteViewModel())
}
