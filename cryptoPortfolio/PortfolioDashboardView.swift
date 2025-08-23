//
//  PortfolioDashboardView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

struct PortfolioDashboardView: View {
    @StateObject private var viewModel = PortfolioViewModel()
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    TopNavigationBar()
                    PortfolioValueHeader(viewModel: viewModel)
                    TimeSelector(viewModel: viewModel)
                    ChartContainer()
                    AssetsSection(viewModel: viewModel)
                    RecentTransactionsSection(viewModel: viewModel)
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Subviews
struct TopNavigationBar: View {
    var body: some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "line.horizontal.3")
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            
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

struct PortfolioValueHeader: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Text("Portfolio Value")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 16))
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.white.opacity(0.6))
                        .font(.system(size: 12))
                }
                
                Spacer()
                
                CurrencyToggleSlider(viewModel: viewModel)
            }
            
            HStack {
                Text(viewModel.displayValue)
                    .foregroundColor(.white)
                    .font(.system(size: 36, weight: .semibold))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
                
                Spacer()
                
                Text(viewModel.displayCurrency)
                    .foregroundColor(.white.opacity(0.7))
                    .font(.system(size: 14, weight: .medium))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
            }
            
            HStack {
                Text(viewModel.displayChange)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
                
                Text("+4.6%")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.green)
                
                Spacer()
            }
        }
        .padding(24)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.3, green: 0.43, blue: 0.96),
                    Color(red: 0.49, green: 0.23, blue: 0.93)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.blue.opacity(0.3), radius: 20, x: 0, y: 10)
    }
}

struct CurrencyToggleSlider: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.2))
                .frame(width: 70, height: 30)
            
            HStack(spacing: 8) {
                Image(systemName: "indianrupeesign")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(viewModel.showInBTC ? .white.opacity(0.6) : .green)
                
                Image(systemName: "bitcoinsign")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(viewModel.showInBTC ? .orange : .white.opacity(0.6))
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: viewModel.showInBTC)
        .onTapGesture {
            viewModel.toggleCurrency()
        }
    }
}

struct TimeSelector: View {
    @ObservedObject var viewModel: PortfolioViewModel
    private let timeRanges = ["1h", "8h", "1d", "1w", "1m", "6m", "1y"]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(timeRanges, id: \.self) { timeRange in
                Button(action: {
                    viewModel.updateTimeRange(timeRange)
                }) {
                    Text(timeRange)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(viewModel.selectedTimeRange == timeRange ? .white : .white.opacity(0.6))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            viewModel.selectedTimeRange == timeRange ?
                            Color.white.opacity(0.2) : Color.clear
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(4)
        .background(Color.white.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

struct ChartContainer: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            HStack {
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text("24 March")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.7))
                    Text("₹ 1,42,340")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            ChartView()
                .frame(height: 160)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
        }
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct AssetsSection: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            ForEach(viewModel.assets) { asset in
                AssetCardView(asset: asset, viewModel: viewModel)
            }
        }
    }
}

struct AssetCardView: View {
    let asset: Asset
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: asset.icon)
                .font(.system(size: 24))
                .foregroundColor(asset.symbol == "BTC" ? .orange : .blue)
                .frame(width: 44, height: 44)
                .background(Color.white.opacity(0.1))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text("\(asset.name) (\(asset.symbol))")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                Text(viewModel.getAssetDisplayValue(asset))
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
            }
            
            Spacer()
            
            Text(asset.formattedChangePercentage)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(asset.isPositive ? .green : .red)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background((asset.isPositive ? Color.green : Color.red).opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 6))
        }
        .padding(16)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct RecentTransactionsSection: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Transactions")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                ForEach(viewModel.transactions) { transaction in
                    TransactionRowView(transaction: transaction)
                }
            }
        }
    }
}

struct TransactionRowView: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: transaction.type.icon)
                .font(.system(size: 16))
                .foregroundColor(.white)
                .frame(width: 36, height: 36)
                .background(transaction.type == .receive ? Color.green.opacity(0.2) : Color.blue.opacity(0.2))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.type.title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                Text(transaction.formattedDate)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(transaction.formattedAmount)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(transaction.asset)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    PortfolioDashboardView()
}
