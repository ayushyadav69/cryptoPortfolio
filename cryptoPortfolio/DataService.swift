//
//  DataService.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

// MARK: - Data Service Protocol

/// Protocol defining the contract for data services in the crypto portfolio app
/// This abstraction allows for easy testing and future implementation of real API services
protocol DataServiceProtocol {
    /// Retrieves the user's portfolio summary information
    func getPortfolio() -> Portfolio
    
    /// Fetches the list of user's cryptocurrency assets
    func getAssets() -> [Asset]
    
    /// Gets the transaction history
    func getTransactions() -> [Transaction]
    
    /// Retrieves available currencies for exchange
    func getCurrencies() -> [Currency]
    
    /// Gets current exchange rate information
    func getExchangeRate() -> ExchangeRate
    
    /// Fetches chart data points for portfolio visualization
    func getChartData() -> [ChartDataPoint]
}

// MARK: - Mock Data Service

/// Mock implementation of DataServiceProtocol for development and testing
/// Provides realistic sample data that simulates API responses
/// Uses singleton pattern to maintain consistent data across the app
class MockDataService: DataServiceProtocol, ObservableObject {
    /// Shared instance for singleton pattern
    static let shared = MockDataService()
    
    /// Private initializer to enforce singleton usage
    private init() {}
    
    /// Returns mock portfolio data with INR values
    /// Simulates a portfolio worth ₹157,342.05 with positive growth
    func getPortfolio() -> Portfolio {
        return Portfolio(
            totalValue: 157342.05,      // Total portfolio value in INR
            change: 1342,               // Recent change amount in INR
            changePercentage: 4.6       // Percentage change (positive growth)
        )
    }
    
    /// Provides sample cryptocurrency assets with current Indian market values
    /// Includes Bitcoin and Ethereum with realistic INR pricing
    func getAssets() -> [Asset] {
        return [
            // Bitcoin asset with current high value
            Asset(
                name: "Bitcoin",
                symbol: "BTC",
                value: 7562502.14,              // Value in INR (high price reflects current BTC rates)
                changePercentage: 3.2,          // Recent positive change
                balance: 0.002126,              // User's BTC holdings (small amount due to high price)
                icon: "bitcoinsign.circle.fill" // SF Symbol for Bitcoin
            ),
            // Ethereum asset with moderate value
            Asset(
                name: "Ether",
                symbol: "ETH",
                value: 179102.50,               // Value in INR
                changePercentage: -1.5,         // Recent negative change
                balance: 2.640,                 // User's ETH holdings
                icon: "e.circle.fill"           // SF Symbol for Ethereum
            )
        ]
    }
    
    /// Generates sample transaction history with different transaction types
    /// Creates realistic dates in the past few days
    func getTransactions() -> [Transaction] {
        return [
            // Recent Bitcoin receive transaction
            Transaction(
                type: .receive,                     // Incoming transaction
                asset: "BTC",
                amount: 0.002126,                   // Small amount due to BTC's high value
                date: Calendar.current.date(byAdding: .day, value: -4, to: Date()) ?? Date(),
                status: .completed
            ),
            // Ethereum send transaction
            Transaction(
                type: .send,                        // Outgoing transaction
                asset: "ETH",
                amount: 0.003126,
                date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date(),
                status: .completed
            ),
            // Litecoin send transaction (older)
            Transaction(
                type: .send,
                asset: "LTC",
                amount: 0.02126,
                date: Calendar.current.date(byAdding: .day, value: -6, to: Date()) ?? Date(),
                status: .completed
            )
        ]
    }
    
    /// Provides available currencies for the exchange feature
    /// Includes major cryptocurrencies and Indian Rupee with current market rates
    func getCurrencies() -> [Currency] {
        return [
            // Ethereum currency option
            Currency(
                symbol: "ETH",
                name: "Ethereum",
                icon: "e.circle.fill",
                color: .blue,                   // Blue theme for ETH
                rate: 176138.80                 // Current INR rate for 1 ETH
            ),
            // Bitcoin currency option
            Currency(
                symbol: "BTC",
                name: "Bitcoin",
                icon: "bitcoinsign.circle.fill",
                color: .orange,                 // Orange theme for BTC (common convention)
                rate: 7562502.14                // Current INR rate for 1 BTC
            ),
            // Indian Rupee as base currency
            Currency(
                symbol: "INR",
                name: "Indian Rupee",
                icon: "indianrupeesign.circle.fill",
                color: .green,                  // Green for local currency
                rate: 1.0                       // Base rate (1 INR = 1 INR)
            )
        ]
    }
    
    /// Returns current exchange rate information for ETH to INR conversion
    /// Includes trading spread and gas fees for realistic exchange simulation
    func getExchangeRate() -> ExchangeRate {
        return ExchangeRate(
            fromAsset: "ETH",
            toAsset: "INR",
            rate: 176138.80,                    // ETH to INR conversion rate
            spread: 0.2,                        // Exchange spread percentage
            gasFee: 422.73                      // Transaction gas fee in INR
        )
    }
    
    /// Generates sample chart data for portfolio visualization
    /// Creates 30 days of mock data with realistic price variations
    func getChartData() -> [ChartDataPoint] {
        let calendar = Calendar.current
        let now = Date()
        var data: [ChartDataPoint] = []
        
        // Generate 30 days of historical data
        for i in 0..<30 {
            // Calculate date going backwards from today
            let date = calendar.date(byAdding: .day, value: -i, to: now) ?? now
            
            // Create realistic value variations
            let baseValue = 150000.0                        // Base portfolio value
            let variation = Double.random(in: -10000...10000) // Random daily fluctuation
            let trendValue = Double(i) * 200               // Slight upward trend over time
            let value = baseValue + variation + trendValue
            
            data.append(ChartDataPoint(date: date, value: value))
        }
        
        // Reverse to get chronological order (oldest to newest)
        return data.reversed()
    }
}
