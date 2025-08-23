//
//  TransactionViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation

/// View model managing transaction summary screen data and user actions
/// Handles portfolio display, transaction filtering, and quick action operations
/// Implements MVVM pattern for clean separation between UI and business logic
class TransactionViewModel: ObservableObject {
    // MARK: - Published Properties (Observable by SwiftUI views)
    
    /// Portfolio data for display in the transaction summary header
    @Published var portfolio: Portfolio
    
    /// Array of user transactions filtered by current time frame
    @Published var transactions: [Transaction] = []
    
    /// Currently selected time frame for transaction filtering
    /// Displays transactions from the specified period (e.g., "Last 4 days")
    @Published var selectedTimeFrame = "Last 4 days"
    
    // MARK: - Private Properties
    
    /// Data service dependency for fetching portfolio and transaction data
    private let dataService: DataServiceProtocol
    
    // MARK: - Initialization
    
    /// Initializes the view model with dependency injection
    /// Loads initial portfolio and transaction data
    /// - Parameter dataService: Service providing transaction data (defaults to mock service)
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.portfolio = dataService.getPortfolio()
        loadTransactions()                              // Load initial transaction data
    }
    
    // MARK: - Data Loading
    
    /// Loads transaction data from the data service
    /// Called during initialization and when time frame changes
    /// In a production app, would apply filtering based on selectedTimeFrame
    func loadTransactions() {
        transactions = dataService.getTransactions()
        // TODO: Apply time frame filtering
        // transactions = dataService.getTransactions(for: selectedTimeFrame)
    }
    
    // MARK: - Quick Action Methods
    
    /// Handles send funds action
    /// In a production app, would navigate to send funds screen or show modal
    func sendAction() {
        print("Send button tapped")
        // TODO: Implement send funds functionality
        // - Navigate to send funds screen
        // - Show amount and recipient selection
        // - Handle transaction creation and confirmation
    }
    
    /// Handles add funds action
    /// In a production app, would show funding options (bank transfer, card, etc.)
    func addAction() {
        print("Add button tapped")
        // TODO: Implement add funds functionality
        // - Show funding method selection (bank, card, crypto deposit)
        // - Navigate to appropriate funding flow
        // - Handle deposit transaction creation
    }
    
    /// Handles receive funds action
    /// In a production app, would show wallet addresses and QR codes
    func receiveAction() {
        print("Receive button tapped")
        // TODO: Implement receive funds functionality
        // - Show wallet addresses for different cryptocurrencies
        // - Generate QR codes for easy sharing
        // - Display deposit instructions
    }
    
    // MARK: - Time Frame Management
    
    /// Updates the selected time frame and reloads transaction data
    /// Provides filtering capability for transaction history
    /// - Parameter timeFrame: New time frame selection (e.g., "Last week", "Last month")
    func updateTimeFrame(_ timeFrame: String) {
        selectedTimeFrame = timeFrame
        // In production app, would filter transactions based on time frame
        loadTransactions()                              // Reload data with new filter
    }
    
    // MARK: - Portfolio Display Helpers
    
    /// Returns formatted portfolio value for display
    /// Provides consistent formatting across the transaction summary screen
    var portfolioFormattedValue: String {
        return portfolio.formattedValue
    }
    
    /// Returns formatted portfolio change amount
    /// Shows recent change in portfolio value with appropriate sign
    var portfolioFormattedChange: String {
        return portfolio.formattedChange
    }
    
    /// Returns formatted portfolio change percentage
    /// Shows recent performance as a percentage with color coding context
    var portfolioFormattedChangePercentage: String {
        return portfolio.formattedChangePercentage
    }
}
