//
//  ExchangeView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

struct ExchangeView: View {
    @StateObject private var viewModel = ExchangeViewModel()
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    ExchangeTopNavigationBar()
                    ExchangeInterface(viewModel: viewModel)
                    ExchangeButton(viewModel: viewModel)
                    ExchangeDetails(viewModel: viewModel)
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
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
struct ExchangeTopNavigationBar: View {
    var body: some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            
            Spacer()
            
            Text("Exchange")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
            
            Spacer()
            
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

struct ExchangeInterface: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            // From Section
            ExchangeCard(
                currency: viewModel.fromCurrency,
                amount: Binding(
                    get: { viewModel.fromAmount },
                    set: { viewModel.updateFromAmount($0) }
                ),
                label: "Send",
                balance: viewModel.getBalance(for: viewModel.fromAsset),
                isEditable: true,
                onCurrencyTap: { viewModel.showFromPicker() }
            )
            
            // Swap Button
            SwapButton(viewModel: viewModel)
            
            // To Section
            ExchangeCard(
                currency: viewModel.toCurrency,
                amount: .constant(viewModel.toAmount),
                label: "Receive",
                balance: viewModel.getBalance(for: viewModel.toAsset),
                isEditable: false,
                onCurrencyTap: { viewModel.showToPicker() }
            )
        }
    }
}

struct ExchangeCard: View {
    let currency: Currency
    @Binding var amount: String
    let label: String
    let balance: String
    let isEditable: Bool
    let onCurrencyTap: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button(action: onCurrencyTap) {
                    HStack(spacing: 12) {
                        Image(systemName: currency.icon)
                            .font(.system(size: 24))
                            .foregroundColor(currency.color)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(currency.symbol)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white)
                            
                            Image(systemName: "chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                }
                
                Spacer()
                
                Text(label)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            HStack {
                if isEditable {
                    TextField("Amount", text: $amount)
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.white)
                        .keyboardType(.decimalPad)
                } else {
                    Text(formatDisplayAmount())
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
            }
            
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
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    private func formatDisplayAmount() -> String {
        if currency.symbol == "INR" {
            return "₹ \(amount)"
        }
        return amount
    }
}

struct SwapButton: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        Button(action: {
            viewModel.swapCurrencies()
        }) {
            Image(systemName: "arrow.up.arrow.down")
                .font(.system(size: 16))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.white.opacity(0.1))
                .clipShape(Circle())
        }
    }
}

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
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.3, green: 0.43, blue: 0.96),
                            Color(red: 0.49, green: 0.23, blue: 0.93)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
        }
    }
}

struct ExchangeDetails: View {
    @ObservedObject var viewModel: ExchangeViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            // Rate
            HStack {
                Text("Rate")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text("1 \(viewModel.fromCurrency.symbol) = \(viewModel.formatRate())")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
            }
            
            // Spread
            HStack {
                Text("Spread")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text("0.2%")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
            }
            
            // Gas Fee (only show for crypto)
            if viewModel.fromCurrency.symbol != "INR" {
                HStack {
                    Text("Gas fee")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                    
                    Spacer()
                    
                    Text("₹ 422.73")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                }
            }
            
            Divider()
                .background(Color.white.opacity(0.2))
            
            // You will receive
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

struct CurrencyPickerSheet: View {
    @Binding var selectedCurrency: String
    let currencies: [Currency]
    let title: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                ForEach(currencies, id: \.symbol) { currency in
                    Button(action: {
                        selectedCurrency = currency.symbol
                        dismiss()
                    }) {
                        HStack(spacing: 16) {
                            Image(systemName: currency.icon)
                                .font(.system(size: 24))
                                .foregroundColor(currency.color)
                                .frame(width: 40, height: 40)
                                .background(Color.white.opacity(0.1))
                                .clipShape(Circle())
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(currency.name)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                                
                                Text(currency.symbol)
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            Spacer()
                            
                            if selectedCurrency == currency.symbol {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 16))
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                
                Spacer()
            }
            .background(Color.black)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    dismiss()
                }
                .foregroundColor(.blue)
            )
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ExchangeView()
}
