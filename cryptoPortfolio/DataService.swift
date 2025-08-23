//
//  DataService.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

// MARK: - Data Service Protocol
protocol DataServiceProtocol {
    func getPortfolio() -> Portfolio
    func getAssets() -> [Asset]
    func getTransactions() -> [Transaction]
    func getCurrencies() -> [Currency]
    func getExchangeRate() -> ExchangeRate
    func getChartData() -> [ChartDataPoint]
}

// MARK: - Mock Data Service
class MockDataService: DataServiceProtocol, ObservableObject {
    static let shared = MockDataService()
    
    private init() {}
    
    func getPortfolio() -> Portfolio {
        return Portfolio(
            totalValue: 157342.05,
            change: 1342,
            changePercentage: 4.6
        )
    }
    
    func getAssets() -> [Asset] {
        return [
            Asset(
                name: "Bitcoin",
                symbol: "BTC",
                value: 7562502.14,
                changePercentage: 3.2,
                balance: 0.002126,
                icon: "bitcoinsign.circle.fill"
            ),
            Asset(
                name: "Ether",
                symbol: "ETH",
                value: 179102.50,
                changePercentage: -1.5,
                balance: 2.640,
                icon: "e.circle.fill"
            )
        ]
    }
    
    func getTransactions() -> [Transaction] {
        return [
            Transaction(
                type: .receive,
                asset: "BTC",
                amount: 0.002126,
                date: Calendar.current.date(byAdding: .day, value: -4, to: Date()) ?? Date(),
                status: .completed
            ),
            Transaction(
                type: .send,
                asset: "ETH",
                amount: 0.003126,
                date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date(),
                status: .completed
            ),
            Transaction(
                type: .send,
                asset: "LTC",
                amount: 0.02126,
                date: Calendar.current.date(byAdding: .day, value: -6, to: Date()) ?? Date(),
                status: .completed
            )
        ]
    }
    
    func getCurrencies() -> [Currency] {
        return [
            Currency(
                symbol: "ETH",
                name: "Ethereum",
                icon: "e.circle.fill",
                color: .blue,
                rate: 176138.80
            ),
            Currency(
                symbol: "BTC",
                name: "Bitcoin",
                icon: "bitcoinsign.circle.fill",
                color: .orange,
                rate: 7562502.14
            ),
            Currency(
                symbol: "INR",
                name: "Indian Rupee",
                icon: "indianrupeesign.circle.fill",
                color: .green,
                rate: 1.0
            )
        ]
    }
    
    func getExchangeRate() -> ExchangeRate {
        return ExchangeRate(
            fromAsset: "ETH",
            toAsset: "INR",
            rate: 176138.80,
            spread: 0.2,
            gasFee: 422.73
        )
    }
    
    func getChartData() -> [ChartDataPoint] {
        let calendar = Calendar.current
        let now = Date()
        var data: [ChartDataPoint] = []
        
        for i in 0..<30 {
            let date = calendar.date(byAdding: .day, value: -i, to: now) ?? now
            let baseValue = 150000.0
            let variation = Double.random(in: -10000...10000)
            let value = baseValue + variation + Double(i) * 200
            data.append(ChartDataPoint(date: date, value: value))
        }
        
        return data.reversed()
    }
}
