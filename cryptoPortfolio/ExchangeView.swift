//
//  ExchangeView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

/// Main exchange view that handles cryptocurrency conversions
/// Provides a complete interface for swapping between different currencies
/// Includes currency selection, amount input, exchange details, and confirmation
struct ExchangeView: View {
    /// View model that manages exchange logic and state
    @StateObject private var viewModel = ExchangeViewModel()
    
    var body: some View {
        ZStack {
            // Dark background consistent with app theme
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Navigation bar with back button and notifications
                    ExchangeTopNavigationBar()
                    
                    // Main exchange interface with currency selection and amounts
                    ExchangeInterface(viewModel: viewModel)
                    
                    // Primary exchange action button
                    ExchangeButton(viewModel: viewModel)
                    
                    // Exchange details showing rates, fees, and final amounts
                    ExchangeDetails(viewModel: viewModel)
                    
                    // Extra spacing for bottom tab bar
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
        // Modal sheet for selecting "from" currency
        .sheet(isPresented: $viewModel.showFromCurrencyPicker) {
            CurrencyPickerSheet(
                selectedCurrency: Binding(
                    get: { viewModel.fromAsset },
                    set: { viewModel.updateFromAsset($0) }
                ),
                currencies: viewModel.fromCurrenciesForPicker,
                title: "Select Currency to Send"
            )
        }
        // Modal sheet for selecting "to" currency
        .sheet(isPresented: $viewModel.showToCurrencyPicker) {
            CurrencyPickerSheet(
                selectedCurrency: Binding(
                    get: { viewModel.toAsset },
                    set: { viewModel.updateToAsset($0) }
                ),
                currencies: viewModel.toCurrenciesForPicker,
                title: "Select Currency to Receive"
            )
        }
    }
}

// MARK: - Subviews

/// Top navigation bar for the exchange screen
/// Includes back navigation and notification access
struct ExchangeTopNavigationBar: View {
    var body: some View {
        HStack {
            // Back navigation button
            Button(action: {}) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            
            Spacer()
            
            // Screen title
            Text("Exchange")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
            
            Spacer()
            
            // Notifications button
            Button(action: {}) {
                Image(systemName: "bell")
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding(.top, 20)
    }
}

/// Main exchange interface containing the two currency cards and swap button
/// Handles the core user interaction for currency exchange
struct ExchangeInterface: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            // "From" currency section - user inputs amount to send
            ExchangeCard(
                currency: viewModel.fromCurrency,
                amount: Binding(
                    get: { viewModel.fromAmount },
                    set: { viewModel.updateFromAmount($0) }
                ),
                label: "Send",
                balance: viewModel.getBalance(for: viewModel.fromAsset),
                isEditable: true,                           // User can edit this amount
                onCurrencyTap: { viewModel.showFromPicker() }
            )
            
            // Swap button to quickly reverse the exchange direction
            SwapButton(viewModel: viewModel)
            
            // "To" currency section - calculated amount to receive
            ExchangeCard(
                currency: viewModel.toCurrency,
                amount: .constant(viewModel.toAmount),      // Read-only, calculated automatically
                label: "Receive",
                balance: viewModel.getBalance(for: viewModel.toAsset),
                isEditable: false,                          // Amount is calculated, not editable
                onCurrencyTap: { viewModel.showToPicker() }
            )
        }
    }
}

/// Individual currency card component used in the exchange interface
/// Displays currency info, amount input/display, and balance information
struct ExchangeCard: View {
    let currency: Currency              // Currency information (name, icon, color)
    @Binding var amount: String         // Amount value (input or calculated)
    let label: String                   // "Send" or "Receive" label
    let balance: String                 // User's balance for this currency
    let isEditable: Bool               // Whether user can edit the amount
    let onCurrencyTap: () -> Void      // Action when currency selector is tapped
    
    var body: some View {
        VStack(spacing: 16) {
            // Currency selector and action label row
            HStack {
                // Currency selection button
                Button(action: onCurrencyTap) {
                    HStack(spacing: 12) {
                        // Currency icon with theme color
                        Image(systemName: currency.icon)
                            .font(.system(size: 24))
                            .foregroundColor(currency.color)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            // Currency symbol (BTC, ETH, etc.)
                            Text(currency.symbol)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white)
                            
                            // Dropdown indicator
                            Image(systemName: "chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                }
                
                Spacer()
                
                // Action label (Send/Receive)
                Text(label)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            // Amount input/display row
            HStack {
                if isEditable {
                    // Editable text field for input amounts
                    TextField("Amount", text: $amount)
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.white)
                        .keyboardType(.decimalPad)              // Numeric keyboard for amounts
                } else {
                    // Read-only text for calculated amounts
                    Text(formatDisplayAmount())
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
            }
            
            // Balance information row
            HStack {
                Text("Balance")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text(balance)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.05))          // Subtle background for card effect
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    /// Formats the amount for display, adding currency symbol for INR
    /// Provides proper formatting based on currency type
    private func formatDisplayAmount() -> String {
        if currency.symbol == "INR" {
            return "₹ \(amount)"                        // Add rupee symbol for Indian currency
        }
        return amount                                   // Show plain amount for cryptocurrencies
    }
}

/// Swap button that allows users to quickly reverse exchange direction
/// Provides immediate feedback and updates the exchange interface
struct SwapButton: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        Button(action: {
            viewModel.swapCurrencies()
        }) {
            Image(systemName: "arrow.up.arrow.down")        // Bidirectional arrow icon
                .font(.system(size: 16))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.white.opacity(0.1))
                .clipShape(Circle())
        }
    }
}

/// Primary action button to execute the exchange
/// Features gradient styling and shadow effects for prominence
struct ExchangeButton: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        Button(action: {
            viewModel.performExchange()
        }) {
            Text("Exchange")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    // Blue-purple gradient for visual appeal
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.3, green: 0.43, blue: 0.96),   // Blue
                            Color(red: 0.49, green: 0.23, blue: 0.93)   // Purple
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5) // Subtle glow effect
        }
    }
}

/// Exchange details panel showing rates, fees, and final calculations
/// Provides transparency about exchange costs and final amounts
struct ExchangeDetails: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            // Current exchange rate information
            HStack {
                Text("Rate")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text("1 \(viewModel.fromCurrency.symbol) = \(viewModel.formatRate())")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
            }
            
            // Trading spread information
            HStack {
                Text("Spread")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text("0.2%")                                // Fixed spread percentage
                    .font(.system(size: 14))
                    .foregroundColor(.white)
            }
            
            // Gas fee (only displayed for cryptocurrency transactions)
            if viewModel.fromCurrency.symbol != "INR" {
                HStack {
                    Text("Gas fee")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                    
                    Spacer()
                    
                    Text("₹ 422.73")                        // Fixed gas fee in INR
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                }
            }
            
            // Divider line for visual separation
            Divider()
                .background(Color.white.opacity(0.2))
            
            // Final amount calculation after all fees
            HStack {
                Text("You will receive")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text(viewModel.formatFinalAmount())
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

/// Modal sheet for currency selection
/// Displays available currencies with icons and allows user selection
struct CurrencyPickerSheet: View {
    @Binding var selectedCurrency: String               // Currently selected currency symbol
    let currencies: [Currency]                          // List of available currencies
    let title: String                                   // Sheet title
    @Environment(\.dismiss) private var dismiss         // SwiftUI dismiss environment
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // List of available currencies
                ForEach(currencies, id: \.symbol) { currency in
                    Button(action: {
                        selectedCurrency = currency.symbol
                        dismiss()                       // Close sheet after selection
                    }) {
                        HStack(spacing: 16) {
                            // Currency icon with background circle
                            Image(systemName: currency.icon)
                                .font(.system(size: 24))
                                .foregroundColor(currency.color)
                                .frame(width: 40, height: 40)
                                .background(Color.white.opacity(0.1))
                                .clipShape(Circle())
                            
                            // Currency information
                            VStack(alignment: .leading, spacing: 2) {
                                Text(currency.name)         // Full name (Bitcoin, Ethereum, etc.)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                                
                                Text(currency.symbol)       // Symbol (BTC, ETH, etc.)
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            Spacer()
                            
                            // Checkmark for currently selected currency
                            if selectedCurrency == currency.symbol {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 16))
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                    }
                    .buttonStyle(PlainButtonStyle())        // Remove default button styling
                }
                
                Spacer()
            }
            .background(Color.black)                        // Dark theme background
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    dismiss()
                }
                .foregroundColor(.blue)
            )
        }
        .preferredColorScheme(.dark)                        // Ensure dark appearance
    }
}

/// Preview provider for SwiftUI canvas
#Preview {
    ExchangeView()
}
