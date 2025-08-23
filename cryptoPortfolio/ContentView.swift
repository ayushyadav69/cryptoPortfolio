//
//  ContentView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 20/08/25.
//

import SwiftUI

/// Main content view that serves as the root container for the crypto portfolio app
/// Implements a tab-based navigation system with four main sections
struct ContentView: View {
    /// Tracks which tab is currently selected (0-3)
    @State private var selectedTab = 0
    
    var body: some View {
        // TabView provides the main navigation structure
        TabView(selection: $selectedTab) {
            
            // Tab 1: Analytics/Portfolio Dashboard
            // Shows portfolio overview, charts, and asset performance
            PortfolioDashboardView()
                .tabItem {
                    Image(systemName: "chart.line.uptrend.xyaxis") // Trending chart icon
                    Text("Analytics")
                }
                .tag(0) // Tab identifier
            
            // Tab 2: Exchange/Trading
            // Handles cryptocurrency exchanges and conversions
            ExchangeView()
                .tabItem {
                    Image(systemName: "arrow.triangle.2.circlepath") // Exchange/swap icon
                    Text("Exchange")
                }
                .tag(1)
            
            // Tab 3: Transaction Records
            // Displays transaction history and portfolio actions
            TransactionsSummaryView()
                .tabItem {
                    Image(systemName: "doc.text") // Document icon for records
                    Text("Record")
                }
                .tag(2)
            
            // Tab 4: Wallet
            // Manages wallet information and settings
            WalletView()
                .tabItem {
                    Image(systemName: "wallet.pass") // Wallet icon
                    Text("Wallet")
                }
                .tag(3)
        }
        .accentColor(.blue) // Sets the active tab color to blue
        .background(Color.black.ignoresSafeArea()) // Dark theme background
    }
}

/// Placeholder view for the Wallet tab
/// Currently displays a simple title - to be implemented with wallet functionality
struct WalletView: View {
    var body: some View {
        ZStack {
            // Dark background consistent with app theme
            Color.black.ignoresSafeArea()
            
            // Temporary placeholder text
            Text("Wallet")
                .foregroundColor(.white)
                .font(.title)
        }
    }
}

/// Preview provider for SwiftUI canvas
#Preview {
    ContentView()
}
