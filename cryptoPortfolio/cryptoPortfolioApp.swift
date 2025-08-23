//
//  cryptoPortfolioApp.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 20/08/25.
//

import SwiftUI

/// Main app entry point for the crypto portfolio application
/// This is the app's lifecycle manager that defines the root scene
@main
struct cryptoPortfolioApp: App {
    var body: some Scene {
        // WindowGroup creates the main app window
        // ContentView serves as the root view containing the tab navigation
        WindowGroup {
            ContentView()
        }
    }
}
