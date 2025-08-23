//
//  TransactionsSummaryView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

/// Transaction summary view showing portfolio overview and transaction management
/// This is the main view for the "Record" tab, providing transaction history and quick actions
/// Features portfolio value display, action buttons, and detailed transaction list
struct TransactionsSummaryView: View {
    /// View model managing transaction data and user actions
    @StateObject private var viewModel = TransactionViewModel()
    
    var body: some View {
        ZStack {
            // Dark background consistent with app theme
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Top navigation with menu and notifications
                    TransactionTopNavigationBar()
                    
                    // Portfolio value card with centered layout
                    TransactionPortfolioValueCard(viewModel: viewModel)
                    
                    // Quick action buttons (Send, Add, Receive)
                    TransactionActionButtons(viewModel: viewModel)
                    
                    // Complete transaction history section
                    TransactionsSection(viewModel: viewModel)
                    
                    // Extra spacing for bottom tab bar clearance
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Subviews

/// Top navigation bar for the transactions screen
/// Provides consistent navigation experience across the app
struct TransactionTopNavigationBar: View {
    var body: some View {
        HStack {
            // Menu button (left side)
            Button(action: {}) {
                Image(systemName: "line.horizontal.3")          // Hamburger menu icon
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))       // Subtle translucent background
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            
            Spacer()
            
            // Notifications button (right side)
            Button(action: {}) {
                Image(systemName: "bell")                       // Notification bell icon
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

/// Portfolio value card with centered layout for transaction screen
/// Displays total portfolio value and recent performance metrics
/// Uses center alignment for focus and visual hierarchy
struct TransactionPortfolioValueCard: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        VStack(spacing: 12) {
            // Currency indicator - centered at top
            HStack {
                Spacer()
                Text("INR")                                     // Currency label
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.1))       // Subtle badge background
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                Spacer()
            }
            
            // Main portfolio value - centered and prominent
            HStack {
                Spacer()
                Text("1,57,342.05")                             // Portfolio total value
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundColor(.white)
                Spacer()
            }
            
            // Performance indicators - centered below main value
            HStack {
                Spacer()
                HStack(spacing: 8) {
                    // Absolute change amount
                    Text("₹ 1,342")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                    
                    // Percentage change with positive color coding
                    Text("+4.6%")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.green)                // Green indicates positive growth
                }
                Spacer()
            }
        }
        .padding(24)
        .background(
            // Premium gradient background matching other value cards
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.3, green: 0.43, blue: 0.96),   // Blue
                    Color(red: 0.49, green: 0.23, blue: 0.93)   // Purple
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.blue.opacity(0.3), radius: 20, x: 0, y: 10) // Elevated shadow effect
    }
}

/// Quick action buttons for common transaction operations
/// Provides immediate access to Send, Add funds, and Receive functions
struct TransactionActionButtons: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        HStack(spacing: 40) {                                   // Even spacing between buttons
            Spacer()
            
            // Send funds button
            ActionButton(
                icon: "arrow.up",                               // Up arrow for outgoing
                title: "Send",
                action: { viewModel.sendAction() }
            )
            
            // Add funds button
            ActionButton(
                icon: "plus",                                   // Plus icon for adding
                title: "Add",
                action: { viewModel.addAction() }
            )
            
            // Receive funds button
            ActionButton(
                icon: "arrow.down",                             // Down arrow for incoming
                title: "Receive",
                action: { viewModel.receiveAction() }
            )
            
            Spacer()
        }
    }
}

/// Reusable action button component for transaction operations
/// Features consistent styling and clear iconography
struct ActionButton: View {
    let icon: String                    // SF Symbol icon name
    let title: String                   // Button label text
    let action: () -> Void             // Action to execute on tap
    
    var body: some View {
        VStack(spacing: 8) {
            // Circular icon button
            Button(action: action) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.white.opacity(0.1))       // Subtle circular background
                    .clipShape(Circle())
            }
            
            // Button label below icon
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.7))
        }
    }
}

/// Complete transactions section with header and transaction list
/// Shows filtered transaction history with time frame indicator
struct TransactionsSection: View {
    @ObservedObject var viewModel: TransactionViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section header with title and time frame filter
            HStack {
                Text("Transactions")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                // Current filter indicator (e.g., "Last 4 days")
                Text(viewModel.selectedTimeFrame)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            // Transaction list with detailed rows
            VStack(spacing: 16) {
                ForEach(viewModel.transactions) { transaction in
                    TransactionDetailRow(transaction: transaction)
                }
            }
        }
    }
}

/// Detailed transaction row with enhanced styling and information
/// Shows transaction type, details, and amounts with appropriate visual coding
struct TransactionDetailRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // Transaction type icon button with color-coded background
            Button(action: {}) {                                // Placeholder for transaction details
                Image(systemName: transaction.type.icon)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        // Color coding based on transaction type
                        transaction.type == .receive ?
                        Color.green.opacity(0.2) :              // Green for incoming
                        Color.blue.opacity(0.2)                 // Blue for outgoing/exchanges
                    )
                    .clipShape(Circle())
            }
            
            // Transaction details column
            VStack(alignment: .leading, spacing: 4) {
                // Transaction type title
                Text(transaction.type.title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                // Transaction date
                Text(transaction.formattedDate)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            // Amount and asset column (right-aligned)
            VStack(alignment: .trailing, spacing: 4) {
                // Transaction amount with appropriate sign
                Text(transaction.formattedAmount)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                // Asset symbol
                Text(transaction.asset)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(.vertical, 12)                                 // Vertical padding for touch targets
        .padding(.horizontal, 16)                               // Horizontal padding for card effect
        .background(Color.white.opacity(0.05))                  // Subtle card background
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

/// Preview provider for SwiftUI canvas
#Preview {
    TransactionsSummaryView()
}
