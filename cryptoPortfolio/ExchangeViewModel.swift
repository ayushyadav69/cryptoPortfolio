//
//  ExchangeViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation

class ExchangeViewModel: ObservableObject {
    @Published var fromAmount: String = "2.640"
    @Published var toAmount: String = "4,65,006.44"
    @Published var fromAsset: String = "ETH"
    @Published var toAsset: String = "INR"
    @Published var showFromCurrencyPicker = false
    @Published var showToCurrencyPicker = false
    
    private let dataService: DataServiceProtocol
    private let currencies: [Currency]
    
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.currencies = dataService.getCurrencies()
    }
    
    var availableCurrencies: [Currency] {
        return currencies
    }
    
    var fromCurrency: Currency {
        currencies.first { $0.symbol == fromAsset } ?? currencies[0]
    }
    
    var toCurrency: Currency {
        currencies.first { $0.symbol == toAsset } ?? currencies[2]
    }
    
    var fromCurrenciesForPicker: [Currency] {
        currencies.filter { $0.symbol != toAsset }
    }
    
    var toCurrenciesForPicker: [Currency] {
        currencies.filter { $0.symbol != fromAsset }
    }
    
    func updateFromAmount(_ amount: String) {
        fromAmount = amount
        calculateToAmount()
    }
    
    func updateFromAsset(_ asset: String) {
        fromAsset = asset
        calculateToAmount()
    }
    
    func updateToAsset(_ asset: String) {
        toAsset = asset
        calculateToAmount()
    }
    
    func swapCurrencies() {
        let tempAsset = fromAsset
        let tempAmount = fromAmount
        
        fromAsset = toAsset
        toAsset = tempAsset
        fromAmount = toAmount
        
        calculateToAmount()
    }
    
    func showFromPicker() {
        showFromCurrencyPicker = true
    }
    
    func showToPicker() {
        showToCurrencyPicker = true
    }
    
    func performExchange() {
        // Implement exchange logic
        print("Exchange: \(fromAmount) \(fromAsset) -> \(toAmount) \(toAsset)")
    }
    
    private func calculateToAmount() {
        guard let amount = Double(fromAmount.replacingOccurrences(of: ",", with: "")) else {
            toAmount = "0"
            return
        }
        
        let convertedAmount = amount * fromCurrency.rate / toCurrency.rate
        
        if toCurrency.symbol == "INR" {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.minimumFractionDigits = 2
            formatter.maximumFractionDigits = 2
            toAmount = formatter.string(from: NSNumber(value: convertedAmount)) ?? "0"
        } else {
            toAmount = String(format: "%.6f", convertedAmount)
        }
    }
    
    func formatAmount(_ amount: String, for currency: String) -> String {
        if currency == "INR" {
            return "₹ \(amount)"
        }
        return amount
    }
    
    func formatRate() -> String {
        let rate = fromCurrency.rate / toCurrency.rate
        if toCurrency.symbol == "INR" {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.minimumFractionDigits = 2
            formatter.maximumFractionDigits = 2
            return "₹ \(formatter.string(from: NSNumber(value: rate)) ?? "0")"
        } else {
            return String(format: "%.6f", rate) + " \(toCurrency.symbol)"
        }
    }
    
    func formatFinalAmount() -> String {
        guard let amount = Double(fromAmount.replacingOccurrences(of: ",", with: "")) else {
            return formatAmount("0", for: toCurrency.symbol)
        }
        
        let convertedAmount = amount * fromCurrency.rate / toCurrency.rate
        let gasFee = fromCurrency.symbol != "INR" ? 422.73 / toCurrency.rate : 0
        let finalAmount = convertedAmount - gasFee
        
        if toCurrency.symbol == "INR" {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.minimumFractionDigits = 2
            formatter.maximumFractionDigits = 2
            return "₹ \(formatter.string(from: NSNumber(value: finalAmount)) ?? "0")"
        } else {
            return String(format: "%.6f", finalAmount) + " \(toCurrency.symbol)"
        }
    }
    
    func getBalance(for currency: String) -> String {
        switch currency {
        case "ETH": return "10.254"
        case "BTC": return "0.002126"
        case "INR": return "4,35,804"
        default: return "0"
        }
    }
}
