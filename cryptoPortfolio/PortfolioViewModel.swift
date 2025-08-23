//
//  PortfolioViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation
import SwiftUI

class PortfolioViewModel: ObservableObject {
    @Published var portfolio: Portfolio
    @Published var assets: [Asset] = []
    @Published var transactions: [Transaction] = []
    @Published var chartData: [ChartDataPoint] = []
    @Published var selectedTimeRange = "1m"
    @Published var showInBTC = false
    
    private let dataService: DataServiceProtocol
    
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.portfolio = dataService.getPortfolio()
        loadData()
    }
    
    func loadData() {
        self.assets = dataService.getAssets()
        self.transactions = dataService.getTransactions()
        self.chartData = dataService.getChartData()
    }
    
    func toggleCurrency() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            showInBTC.toggle()
        }
    }
    
    func updateTimeRange(_ range: String) {
        selectedTimeRange = range
        // In real app, would fetch new chart data based on time range
    }
    
    var displayValue: String {
        if showInBTC {
            let btcRate = getBTCRate()
            let btcValue = portfolio.totalValue / btcRate
            return String(format: "%.6f", btcValue) + " BTC"
        } else {
            return portfolio.formattedValue
        }
    }
    
    var displayCurrency: String {
        return showInBTC ? "BTC" : "INR"
    }
    
    var displayChange: String {
        return showInBTC ? "+0.000018 BTC" : "₹ 1,342"
    }
    
    private func getBTCRate() -> Double {
        return assets.first { $0.symbol == "BTC" }?.value ?? 7562502.14
    }
    
    func getAssetDisplayValue(_ asset: Asset) -> String {
        if showInBTC {
            let btcRate = getBTCRate()
            let btcValue = asset.value / btcRate
            return String(format: "%.6f", btcValue) + " BTC"
        } else {
            return asset.formattedValue
        }
    }
}
