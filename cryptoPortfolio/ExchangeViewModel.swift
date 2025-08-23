//
//  ExchangeViewModel.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import Foundation

/// View model that manages the exchange functionality and business logic
/// Handles currency conversion calculations, user input validation, and UI state management
/// Uses the MVVM pattern to separate business logic from UI concerns
class ExchangeViewModel: ObservableObject {
    // MARK: - Published Properties (Observable by SwiftUI views)
    
    /// Amount user wants to send (editable by user)
    @Published var fromAmount: String = "2.640"
    
    /// Calculated amount user will receive (auto-calculated)
    @Published var toAmount: String = "4,65,006.44"
    
    /// Selected currency to send from (default: Ethereum)
    @Published var fromAsset: String = "ETH"
    
    /// Selected currency to receive (default: Indian Rupees)
    @Published var toAsset: String = "INR"
    
    /// Controls visibility of "from" currency picker sheet
    @Published var showFromCurrencyPicker = false
    
    /// Controls visibility of "to" currency picker sheet
    @Published var showToCurrencyPicker = false
    
    // MARK: - Private Properties
    
    /// Data service for fetching currency and rate information
    private let dataService: DataServiceProtocol
    
    /// Available currencies for exchange operations
    private let currencies: [Currency]
    
    // MARK: - Initialization
    
    /// Initializes the view model with dependency injection
    /// - Parameter dataService: Service providing currency data (defaults to mock service)
    init(dataService: DataServiceProtocol = MockDataService.shared) {
        self.dataService = dataService
        self.currencies = dataService.getCurrencies()
    }
    
    // MARK: - Computed Properties
    
    /// All available currencies in the system
    var availableCurrencies: [Currency] {
        return currencies
    }
    
    /// Currency object for the "from" selection
    /// Returns the first available currency if selected currency is not found
    var fromCurrency: Currency {
        currencies.first { $0.symbol == fromAsset } ?? currencies[0]
    }
    
    /// Currency object for the "to" selection
    /// Defaults to INR (index 2) if selected currency is not found
    var toCurrency: Currency {
        currencies.first { $0.symbol == toAsset } ?? currencies[2]
    }
    
    /// Currencies available for "from" selection (excludes currently selected "to" currency)
    /// Prevents user from selecting the same currency for both sides
    var fromCurrenciesForPicker: [Currency] {
        currencies.filter { $0.symbol != toAsset }
    }
    
    /// Currencies available for "to" selection (excludes currently selected "from" currency)
    var toCurrenciesForPicker: [Currency] {
        currencies.filter { $0.symbol != fromAsset }
    }
    
    // MARK: - Public Methods
    
    /// Updates the "from" amount and recalculates the "to" amount
    /// Called when user types in the amount field
    /// - Parameter amount: New amount string entered by user
    func updateFromAmount(_ amount: String) {
        fromAmount = amount
        calculateToAmount()                 // Automatically update conversion result
    }
    
    /// Updates the "from" asset selection and recalculates conversion
    /// Called when user selects a different source currency
    /// - Parameter asset: New source currency symbol
    func updateFromAsset(_ asset: String) {
        fromAsset = asset
        calculateToAmount()                 // Recalculate with new rates
    }
    
    /// Updates the "to" asset selection and recalculates conversion
    /// Called when user selects a different target currency
    /// - Parameter asset: New target currency symbol
    func updateToAsset(_ asset: String) {
        toAsset = asset
        calculateToAmount()                 // Recalculate with new rates
    }
    
    /// Swaps the "from" and "to" currencies and amounts
    /// Provides quick way to reverse the exchange direction
    func swapCurrencies() {
        let tempAsset = fromAsset
        let tempAmount = fromAmount
        
        fromAsset = toAsset                 // Swap currency selections
        toAsset = tempAsset
        fromAmount = toAmount               // Use calculated amount as new input
        
        calculateToAmount()                 // Recalculate for swapped direction
    }
    
    /// Shows the currency picker sheet for "from" currency selection
    func showFromPicker() {
        showFromCurrencyPicker = true
    }
    
    /// Shows the currency picker sheet for "to" currency selection
    func showToPicker() {
        showToCurrencyPicker = true
    }
    
    /// Executes the exchange operation
    /// In a real app, this would communicate with an exchange API
    func performExchange() {
        // Placeholder for actual exchange logic
        print("Exchange: \(fromAmount) \(fromAsset) -> \(toAmount) \(toAsset)")
        // TODO: Implement actual exchange API calls
        // TODO: Add transaction confirmation
        // TODO: Update user balances after successful exchange
    }
    
    // MARK: - Private Methods
    
    /// Calculates the "to" amount based on current "from" amount and exchange rates
    /// Handles different number formatting for different currency types
    private func calculateToAmount() {
        // Parse input amount, removing any comma separators
        guard let amount = Double(fromAmount.replacingOccurrences(of: ",", with: "")) else {
            toAmount = "0"                  // Default to 0 if input is invalid
            return
        }
        
        // Perform currency conversion using exchange rates
        // Formula: (amount * fromRate) / toRate
        let convertedAmount = amount * fromCurrency.rate / toCurrency.rate
        
        // Format output based on target currency type
        if toCurrency.symbol == "INR" {
            // Format INR amounts with comma separators and 2 decimal places
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","           // Indian number formatting
            formatter.minimumFractionDigits = 2
            formatter.maximumFractionDigits = 2
            toAmount = formatter.string(from: NSNumber(value: convertedAmount)) ?? "0"
        } else {
            // Format cryptocurrency amounts with 6 decimal places for precision
            toAmount = String(format: "%.6f", convertedAmount)
        }
    }
    
    /// Formats amount with appropriate currency symbol
    /// - Parameters:
    ///   - amount: The amount string to format
    ///   - currency: The currency type for formatting
    /// - Returns: Formatted amount string with currency symbol
    func formatAmount(_ amount: String, for currency: String) -> String {
        if currency == "INR" {
            return "₹ \(amount)"                        // Add rupee symbol
        }
        return amount                                   // Return plain amount for crypto
    }
    
    /// Formats the exchange rate for display in the details section
    /// Shows how much of the target currency equals 1 unit of source currency
    /// - Returns: Formatted rate string (e.g., "₹ 1,76,138.80" or "0.000132 BTC")
    func formatRate() -> String {
        let rate = fromCurrency.rate / toCurrency.rate
        
        if toCurrency.symbol == "INR" {
            // Format INR rates with comma separators
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.minimumFractionDigits = 2
            formatter.maximumFractionDigits = 2
            return "₹ \(formatter.string(from: NSNumber(value: rate)) ?? "0")"
        } else {
            // Format crypto rates with 6 decimal precision
            return String(format: "%.6f", rate) + " \(toCurrency.symbol)"
        }
    }
    
    /// Calculates and formats the final amount after deducting fees
    /// Takes into account gas fees for cryptocurrency transactions
    /// - Returns: Final amount user will receive after all deductions
    func formatFinalAmount() -> String {
        // Parse the input amount
        guard let amount = Double(fromAmount.replacingOccurrences(of: ",", with: "")) else {
            return formatAmount("0", for: toCurrency.symbol)
        }
        
        // Calculate base conversion amount
        let convertedAmount = amount * fromCurrency.rate / toCurrency.rate
        
        // Calculate gas fee (only for crypto transactions, convert to target currency)
        let gasFee = fromCurrency.symbol != "INR" ? 422.73 / toCurrency.rate : 0
        
        // Final amount after fee deduction
        let finalAmount = convertedAmount - gasFee
        
        // Format based on target currency type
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
    
    /// Returns the user's balance for a specific currency
    /// In a real app, this would fetch from a wallet service or API
    /// - Parameter currency: Currency symbol to get balance for
    /// - Returns: Formatted balance string
    func getBalance(for currency: String) -> String {
        // Mock balance data - in real app, would fetch from wallet service
        switch currency {
        case "ETH": return "10.254"         // User's Ethereum balance
        case "BTC": return "0.002126"       // User's Bitcoin balance
        case "INR": return "4,35,804"       // User's INR balance
        default: return "0"                 // Default for unknown currencies
        }
    }
}
