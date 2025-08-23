//
//  TransactionsSummaryView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

struct TransactionsSummaryView: View {
    @StateObject private var viewModel = TransactionViewModel()
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    TransactionTopNavigationBar()
                    TransactionPortfolioValueCard(viewModel: viewModel)
                    TransactionActionButtons(viewModel: viewModel)
                    TransactionsSection(viewModel: viewModel)
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Subviews
struct TransactionTopNavigationBar: View {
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

struct TransactionPortfolioValueCard: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        VStack(spacing: 12) {
            // INR label - center aligned
            HStack {
                Spacer()
                Text("INR")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                Spacer()
            }
            
            // Portfolio value - center aligned
            HStack {
                Spacer()
                Text("1,57,342.05")
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundColor(.white)
                Spacer()
            }
            
            // Change indicator - center aligned
            HStack {
                Spacer()
                HStack(spacing: 8) {
                    Text("₹ 1,342")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text("+4.6%")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.green)
                }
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

struct TransactionActionButtons: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        HStack(spacing: 40) {
            Spacer()
            
            // Send Button
            ActionButton(
                icon: "arrow.up",
                title: "Send",
                action: { viewModel.sendAction() }
            )
            
            // Add Button
            ActionButton(
                icon: "plus",
                title: "Add",
                action: { viewModel.addAction() }
            )
            
            // Receive Button
            ActionButton(
                icon: "arrow.down",
                title: "Receive",
                action: { viewModel.receiveAction() }
            )
            
            Spacer()
        }
    }
}

struct ActionButton: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 8) {
            Button(action: action) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
            
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.7))
        }
    }
}

struct TransactionsSection: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section Header
            HStack {
                Text("Transactions")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text(viewModel.selectedTimeFrame)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            // Transaction List
            VStack(spacing: 16) {
                ForEach(viewModel.transactions) { transaction in
                    TransactionDetailRow(transaction: transaction)
                }
            }
        }
    }
}

struct TransactionDetailRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // Transaction Icon
            Button(action: {}) {
                Image(systemName: transaction.type.icon)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        transaction.type == .receive ?
                        Color.green.opacity(0.2) :
                        Color.blue.opacity(0.2)
                    )
                    .clipShape(Circle())
            }
            
            // Transaction Details
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.type.title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                Text(transaction.formattedDate)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            // Amount and Asset
            VStack(alignment: .trailing, spacing: 4) {
                Text(transaction.formattedAmount)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(transaction.asset)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    TransactionsSummaryView()
}
