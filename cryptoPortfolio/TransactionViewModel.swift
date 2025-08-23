//
//  TransactionViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation

class TransactionViewModel: ObservableObject {
    @Published var portfolio: Portfolio
    @Published var transactions: [Transaction] = []
    @Published var selectedTimeFrame = "Last 4 days"
    
    private let dataService: DataServiceProtocol
    
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.portfolio = dataService.getPortfolio()
        loadTransactions()
    }
    
    func loadTransactions() {
        transactions = dataService.getTransactions()
    }
    
    func sendAction() {
        print("Send button tapped")
        // Implement send logic
    }
    
    func addAction() {
        print("Add button tapped")
        // Implement add funds logic
    }
    
    func receiveAction() {
        print("Receive button tapped")
        // Implement receive logic
    }
    
    func updateTimeFrame(_ timeFrame: String) {
        selectedTimeFrame = timeFrame
        // In real app, would filter transactions based on time frame
        loadTransactions()
    }
    
    var portfolioFormattedValue: String {
        return portfolio.formattedValue
    }
    
    var portfolioFormattedChange: String {
        return portfolio.formattedChange
    }
    
    var portfolioFormattedChangePercentage: String {
        return portfolio.formattedChangePercentage
    }
}
