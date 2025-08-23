//
//  Models.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

// MARK: - Portfolio Models

/// Represents the user's overall cryptocurrency portfolio
/// Contains total value, recent changes, and formatting utilities for display
struct Portfolio {
    let totalValue: Double          // Total portfolio value in the base currency
    let change: Double              // Recent change in value (can be positive or negative)
    let changePercentage: Double    // Recent change as a percentage
    let currency: String = "INR"    // Base currency (hardcoded to Indian Rupees)
    
    /// Formats the total portfolio value as a currency string with Indian number formatting
    /// Uses comma separators for thousands (e.g., "₹ 1,57,342")
    var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","           // Indian style comma separation
        let number = NSNumber(value: totalValue)
        let formatted = formatter.string(from: number) ?? String(totalValue)
        return "₹ \(formatted)"                     // Prepend Indian Rupee symbol
    }
    
    /// Formats the change amount with proper sign indication
    /// Positive changes get "+" prefix, negative changes automatically have "-"
    var formattedChange: String {
        let prefix = change >= 0 ? "+" : ""         // Add "+" for positive changes
        return "\(prefix)₹ \(String(format: "%.0f", abs(change)))"
    }
    
    /// Formats the percentage change with sign and percentage symbol
    /// Used to show portfolio performance over time
    var formattedChangePercentage: String {
        let prefix = changePercentage >= 0 ? "+" : ""
        return "\(prefix)\(String(format: "%.1f", changePercentage))%"
    }
}

// MARK: - Asset Models

/// Represents an individual cryptocurrency asset in the user's portfolio
/// Contains asset information, current value, and performance data
struct Asset: Identifiable {
    let id = UUID()                 // Unique identifier for SwiftUI list management
    let name: String                // Full name (e.g., "Bitcoin")
    let symbol: String              // Trading symbol (e.g., "BTC")
    let value: Double               // Current value in base currency
    let changePercentage: Double    // Recent percentage change in price
    let balance: Double             // User's holdings of this asset
    let icon: String                // SF Symbol name for the asset icon
    
    /// Formats the asset value as Indian currency with proper number formatting
    var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        let number = NSNumber(value: value)
        let formatted = formatter.string(from: number) ?? String(value)
        return "₹ \(formatted)"
    }
    
    /// Formats the percentage change with appropriate sign prefix
    var formattedChangePercentage: String {
        let prefix = changePercentage >= 0 ? "+" : ""
        return "\(prefix)\(String(format: "%.1f", changePercentage))%"
    }
    
    /// Determines if the asset performance is positive (for UI color coding)
    var isPositive: Bool {
        return changePercentage >= 0
    }
}

// MARK: - Transaction Models

/// Represents a cryptocurrency transaction in the user's history
/// Supports different transaction types and includes all necessary details for display
struct Transaction: Identifiable {
    let id = UUID()                         // Unique identifier for SwiftUI
    let type: TransactionType               // Type of transaction (send/receive/exchange)
    let asset: String                       // Asset symbol involved in transaction
    let amount: Double                      // Transaction amount
    let date: Date                          // When the transaction occurred
    let status: TransactionStatus           // Current status of the transaction
    
    /// Enumeration of possible transaction types
    /// Each type has associated display properties
    enum TransactionType {
        case receive    // Incoming transactions
        case send       // Outgoing transactions
        case exchange   // Currency exchange transactions
        
        /// User-friendly title for the transaction type
        var title: String {
            switch self {
            case .receive: return "Receive"
            case .send: return "Sent"
            case .exchange: return "Exchange"
            }
        }
        
        /// SF Symbol icon representing the transaction type
        var icon: String {
            switch self {
            case .receive: return "arrow.down"              // Down arrow for incoming
            case .send: return "arrow.up"                   // Up arrow for outgoing
            case .exchange: return "arrow.triangle.2.circlepath" // Circular arrows for exchange
            }
        }
    }
    
    /// Enumeration of possible transaction statuses
    enum TransactionStatus {
        case completed  // Transaction has been finalized
        case pending    // Transaction is being processed
        case failed     // Transaction failed to complete
    }
    
    /// Formats the transaction amount with appropriate sign prefix
    /// Receive transactions get "+" prefix, others don't get explicit prefix
    var formattedAmount: String {
        let prefix = type == .receive ? "+" : ""
        return "\(prefix)\(String(format: "%.6f", amount))" // 6 decimal places for crypto precision
    }
    
    /// Formats the transaction date in a compact, readable format
    /// Shows day and abbreviated month (e.g., "24 Aug")
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM"                     // Day + abbreviated month
        return formatter.string(from: date)
    }
}

// MARK: - Exchange Models

/// Represents a currency available for exchange operations
/// Contains display properties and conversion rates
struct Currency {
    let symbol: String      // Currency symbol (BTC, ETH, INR)
    let name: String        // Full currency name
    let icon: String        // SF Symbol for display
    let color: Color        // Theme color for the currency
    let rate: Double        // Exchange rate to base currency (INR)
}

/// Represents exchange rate information between two currencies
/// Includes trading costs and fees for realistic exchange calculations
struct ExchangeRate {
    let fromAsset: String       // Source currency symbol
    let toAsset: String         // Target currency symbol
    let rate: Double            // Conversion rate
    let spread: Double          // Trading spread percentage
    let gasFee: Double          // Network/gas fee for the transaction
    
    /// Formats the exchange rate for display with proper currency symbols
    var formattedRate: String {
        return "1 \(fromAsset) = ₹ \(String(format: "%.2f", rate))"
    }
    
    /// Formats the trading spread as a percentage
    var formattedSpread: String {
        return "\(String(format: "%.1f", spread))%"
    }
    
    /// Formats the gas fee in Indian Rupees
    var formattedGasFee: String {
        return "₹ \(String(format: "%.2f", gasFee))"
    }
}

// MARK: - Chart Data Models

/// Represents a single data point for portfolio chart visualization
/// Contains timestamp and portfolio value for that point in time
struct ChartDataPoint {
    let date: Date      // Point in time
    let value: Double   // Portfolio value at that time
}
