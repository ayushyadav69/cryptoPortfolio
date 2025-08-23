//
//  ContentView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 22/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            PortfolioDashboardView()
                .tabItem {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                    Text("Analytics")
                }
                .tag(0)
            
            ExchangeView()
                .tabItem {
                    Image(systemName: "arrow.triangle.2.circlepath")
                    Text("Exchange")
                }
                .tag(1)
            
            TransactionsSummaryView()
                .tabItem {
                    Image(systemName: "doc.text")
                    Text("Record")
                }
                .tag(2)
            
            WalletView()
                .tabItem {
                    Image(systemName: "wallet.pass")
                    Text("Wallet")
                }
                .tag(3)
        }
        .accentColor(.blue)
        .background(Color.black.ignoresSafeArea())
    }
}

struct WalletView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Wallet")
                .foregroundColor(.white)
                .font(.title)
        }
    }
}

#Preview {
    ContentView()
}
