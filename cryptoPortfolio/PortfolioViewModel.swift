//
//  PortfolioViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

/// View model managing portfolio dashboard data and user interactions
/// Implements MVVM pattern to separate business logic from UI components
/// Handles currency display modes, time range filtering, and data formatting
class PortfolioViewModel: ObservableObject {
    // MARK: - Published Properties (Observable by SwiftUI views)
    
    /// Main portfolio data containing total value and performance metrics
    @Published var portfolio: Portfolio
    
    /// Array of user's cryptocurrency assets with current values and performance
    @Published var assets: [Asset] = []
    
    /// Recent transaction history for display in dashboard
    @Published var transactions: [Transaction] = []
    
    /// Chart data points for portfolio visualization over time
    @Published var chartData: [ChartDataPoint] = []
    
    /// Currently selected time range for chart filtering (default: 1 month)
    @Published var selectedTimeRange = "1m"
    
    /// Controls whether portfolio values are displayed in BTC or INR
    /// false = INR mode, true = BTC mode
    @Published var showInBTC = false
    
    // MARK: - Private Properties
    
    /// Data service dependency for fetching portfolio information
    private let dataService: DataServiceProtocol
    
    // MARK: - Initialization
    
    /// Initializes the view model with dependency injection
    /// Immediately loads initial data from the data service
    /// - Parameter dataService: Service providing portfolio data (defaults to mock service)
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.portfolio = dataService.getPortfolio()
        loadData()                              // Load initial data on creation
    }
    
    // MARK: - Data Loading
    
    /// Loads all required data from the data service
    /// Called during initialization and when data refresh is needed
    func loadData() {
        self.assets = dataService.getAssets()
        self.transactions = dataService.getTransactions()
        self.chartData = dataService.getChartData()
    }
    
    // MARK: - User Interactions
    
    /// Toggles between INR and BTC display modes with smooth animation
    /// Provides immediate visual feedback through spring animation
    func toggleCurrency() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            showInBTC.toggle()
        }
    }
    
    /// Updates the selected time range for chart filtering
    /// In a production app, this would trigger new data fetching
    /// - Parameter range: New time range selection (e.g., "1d", "1w", "1m")
    func updateTimeRange(_ range: String) {
        selectedTimeRange = range
        // TODO: In real app, would fetch new chart data based on time range
        // loadChartData(for: range)
    }
    
    // MARK: - Display Value Computed Properties
    
    /// Formats the main portfolio value based on current display mode
    /// Returns either INR currency format or BTC equivalent with precision
    var displayValue: String {
        if showInBTC {
            // Convert INR value to BTC using current BTC rate
            let btcRate = getBTCRate()
            let btcValue = portfolio.totalValue / btcRate
            return String(format: "%.6f", btcValue) + " BTC"    // 6 decimal precision for BTC
        } else {
            // Return formatted INR value with comma separators
            return portfolio.formattedValue
        }
    }
    
    /// Returns the current display currency symbol
    /// Used for currency indicator badge in the UI
    var displayCurrency: String {
        return showInBTC ? "BTC" : "INR"
    }
    
    /// Formats the portfolio change amount based on display mode
    /// Shows recent change in the appropriate currency format
    var displayChange: String {
        return showInBTC ? "+0.000018 BTC" : "₹ 1,342"         // Mock values for different currencies
    }
    
    // MARK: - Helper Methods
    
    /// Retrieves the current BTC exchange rate from assets data
    /// Used for INR to BTC conversions throughout the app
    /// - Returns: Current BTC rate in INR, with fallback to default value
    private func getBTCRate() -> Double {
        return assets.first { $0.symbol == "BTC" }?.value ?? 7562502.14
    }
    
    /// Formats an individual asset's display value based on current currency mode
    /// Provides consistent formatting across the portfolio dashboard
    /// - Parameter asset: Asset to format value for
    /// - Returns: Formatted value string in current display currency
    func getAssetDisplayValue(_ asset: Asset) -> String {
        if showInBTC {
            // Convert asset value to BTC equivalent
            let btcRate = getBTCRate()
            let btcValue = asset.value / btcRate
            return String(format: "%.6f", btcValue) + " BTC"
        } else {
            // Return formatted INR value
            return asset.formattedValue
        }
    }
}
