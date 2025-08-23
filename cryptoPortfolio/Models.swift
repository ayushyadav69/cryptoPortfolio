//
//  Models.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

// MARK: - Portfolio Models
struct Portfolio {
    let totalValue: Double
    let change: Double
    let changePercentage: Double
    let currency: String = "INR"
    
    var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        let number = NSNumber(value: totalValue)
        let formatted = formatter.string(from: number) ?? String(totalValue)
        return "₹ \(formatted)"
    }
    
    var formattedChange: String {
        let prefix = change >= 0 ? "+" : ""
        return "\(prefix)₹ \(String(format: "%.0f", abs(change)))"
    }
    
    var formattedChangePercentage: String {
        let prefix = changePercentage >= 0 ? "+" : ""
        return "\(prefix)\(String(format: "%.1f", changePercentage))%"
    }
}

// MARK: - Asset Models
struct Asset: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let value: Double
    let changePercentage: Double
    let balance: Double
    let icon: String
    
    var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        let number = NSNumber(value: value)
        let formatted = formatter.string(from: number) ?? String(value)
        return "₹ \(formatted)"
    }
    
    var formattedChangePercentage: String {
        let prefix = changePercentage >= 0 ? "+" : ""
        return "\(prefix)\(String(format: "%.1f", changePercentage))%"
    }
    
    var isPositive: Bool {
        return changePercentage >= 0
    }
}

// MARK: - Transaction Models
struct Transaction: Identifiable {
    let id = UUID()
    let type: TransactionType
    let asset: String
    let amount: Double
    let date: Date
    let status: TransactionStatus
    
    enum TransactionType {
        case receive
        case send
        case exchange
        
        var title: String {
            switch self {
            case .receive: return "Receive"
            case .send: return "Sent"
            case .exchange: return "Exchange"
            }
        }
        
        var icon: String {
            switch self {
            case .receive: return "arrow.down"
            case .send: return "arrow.up"
            case .exchange: return "arrow.triangle.2.circlepath"
            }
        }
    }
    
    enum TransactionStatus {
        case completed
        case pending
        case failed
    }
    
    var formattedAmount: String {
        let prefix = type == .receive ? "+" : ""
        return "\(prefix)\(String(format: "%.6f", amount))"
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM"
        return formatter.string(from: date)
    }
}

// MARK: - Exchange Models
struct Currency {
    let symbol: String
    let name: String
    let icon: String
    let color: Color
    let rate: Double // Rate in INR
}

struct ExchangeRate {
    let fromAsset: String
    let toAsset: String
    let rate: Double
    let spread: Double
    let gasFee: Double
    
    var formattedRate: String {
        return "1 \(fromAsset) = ₹ \(String(format: "%.2f", rate))"
    }
    
    var formattedSpread: String {
        return "\(String(format: "%.1f", spread))%"
    }
    
    var formattedGasFee: String {
        return "₹ \(String(format: "%.2f", gasFee))"
    }
}

// MARK: - Chart Data Models
struct ChartDataPoint {
    let date: Date
    let value: Double
}
