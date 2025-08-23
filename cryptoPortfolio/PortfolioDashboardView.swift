//
//  PortfolioDashboardView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

/// Main dashboard view displaying portfolio overview, charts, and asset performance
/// This is the primary screen users see when opening the app's Analytics tab
/// Provides comprehensive portfolio information with interactive elements
struct PortfolioDashboardView: View {
    /// View model managing portfolio data and user interactions
    @StateObject private var viewModel = PortfolioViewModel()
    
    var body: some View {
        ZStack {
            // Dark background consistent with app theme
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Navigation bar with menu and notifications
                    TopNavigationBar()
                    
                    // Main portfolio value display with currency toggle
                    PortfolioValueHeader(viewModel: viewModel)
                    
                    // Time range selector for chart data
                    TimeSelector(viewModel: viewModel)
                    
                    // Interactive chart showing portfolio performance
                    ChartContainer()
                    
                    // Individual cryptocurrency assets section
                    AssetsSection(viewModel: viewModel)
                    
                    // Recent transaction history
                    RecentTransactionsSection(viewModel: viewModel)
                    
                    // Extra spacing for bottom tab bar clearance
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Subviews

/// Top navigation bar with menu and notification access
/// Provides primary navigation controls for the dashboard
struct TopNavigationBar: View {
    var body: some View {
        HStack {
            // Menu/sidebar button (left side)
            Button(action: {}) {
                Image(systemName: "line.horizontal.3")          // Hamburger menu icon
                    .foregroundColor(.white)
                    .font(.system(size: 18))
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.1))       // Subtle background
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

/// Main portfolio value header with gradient background and currency toggle
/// Features animated transitions between INR and BTC display modes
struct PortfolioValueHeader: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Top row with "Portfolio Value" label and currency toggle
            HStack {
                // Portfolio label with navigation indicator
                HStack(spacing: 8) {
                    Text("Portfolio Value")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 16))
                    
                    // Right arrow indicating more details available
                    Image(systemName: "chevron.right")
                        .foregroundColor(.white.opacity(0.6))
                        .font(.system(size: 12))
                }
                
                Spacer()
                
                // Currency toggle slider (INR ⟷ BTC)
                CurrencyToggleSlider(viewModel: viewModel)
            }
            
            // Main value display row with animated currency switching
            HStack {
                Text(viewModel.displayValue)
                    .foregroundColor(.white)
                    .font(.system(size: 36, weight: .semibold))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC) // Smooth currency switch
                
                Spacer()
                
                // Currency indicator badge
                Text(viewModel.displayCurrency)
                    .foregroundColor(.white.opacity(0.7))
                    .font(.system(size: 14, weight: .medium))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
            }
            
            // Change indicators row showing recent performance
            HStack {
                // Absolute change amount (animated with currency switch)
                Text(viewModel.displayChange)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC)
                
                // Percentage change (always shows positive growth)
                Text("+4.6%")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.green)                    // Green indicates positive performance
                
                Spacer()
            }
        }
        .padding(24)
        .background(
            // Blue-purple gradient background for premium look
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.3, green: 0.43, blue: 0.96),       // Blue
                    Color(red: 0.49, green: 0.23, blue: 0.93)       // Purple
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.blue.opacity(0.3), radius: 20, x: 0, y: 10) // Elevated shadow effect
    }
}

/// Currency toggle slider allowing users to switch between INR and BTC display
/// Provides visual feedback and smooth animations for currency switching
struct CurrencyToggleSlider: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        ZStack {
            // Background container for the toggle
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.2))
                .frame(width: 70, height: 30)
            
            // Currency icons with color-coded states
            HStack(spacing: 8) {
                // Indian Rupee symbol
                Image(systemName: "indianrupeesign")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(viewModel.showInBTC ? .white.opacity(0.6) : .green) // Active/inactive states
                
                // Bitcoin symbol
                Image(systemName: "bitcoinsign")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(viewModel.showInBTC ? .orange : .white.opacity(0.6))
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: viewModel.showInBTC) // Spring animation
        .onTapGesture {
            viewModel.toggleCurrency()                      // Switch currency display mode
        }
    }
}

/// Time range selector for filtering chart data
/// Allows users to view portfolio performance over different time periods
struct TimeSelector: View {
    @ObservedObject var viewModel: PortfolioViewModel
    private let timeRanges = ["1h", "8h", "1d", "1w", "1m", "6m", "1y"] // Available time ranges
    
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
                            // Highlight selected time range
                            viewModel.selectedTimeRange == timeRange ?
                            Color.white.opacity(0.2) : Color.clear
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(4)
        .background(Color.white.opacity(0.1))               // Container background
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            // Subtle border for definition
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

/// Container for the portfolio chart with current value indicator
/// Shows the animated chart component with contextual information
struct ChartContainer: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            // Current value indicator (top-right of chart)
            HStack {
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text("24 March")                            // Current date
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.7))
                    Text("₹ 1,42,340")                         // Current portfolio value
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.1))          // Subtle background for readability
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            // The actual animated chart component
            ChartView()
                .frame(height: 160)                            // Fixed height for consistency
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
        }
        .background(Color.white.opacity(0.05))                 // Chart container background
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

/// Section displaying individual cryptocurrency assets
/// Shows each asset's performance and value in a card-based layout
struct AssetsSection: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            // Generate asset cards for each cryptocurrency
            ForEach(viewModel.assets) { asset in
                AssetCardView(asset: asset, viewModel: viewModel)
            }
        }
    }
}

/// Individual asset card showing cryptocurrency information and performance
/// Displays icon, name, value, and percentage change with appropriate color coding
struct AssetCardView: View {
    let asset: Asset                                    // Asset data model
    @ObservedObject var viewModel: PortfolioViewModel   // For currency display logic
    
    var body: some View {
        HStack(spacing: 16) {
            // Cryptocurrency icon with color coding
            Image(systemName: asset.icon)
                .font(.system(size: 24))
                .foregroundColor(asset.symbol == "BTC" ? .orange : .blue) // BTC = orange, others = blue
                .frame(width: 44, height: 44)
                .background(Color.white.opacity(0.1))
                .clipShape(Circle())
            
            // Asset information column
            VStack(alignment: .leading, spacing: 4) {
                // Asset name and symbol
                Text("\(asset.name) (\(asset.symbol))")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                // Current value (with currency switching support)
                Text(viewModel.getAssetDisplayValue(asset))
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .animation(.easeInOut(duration: 0.3), value: viewModel.showInBTC) // Smooth currency transition
            }
            
            Spacer()
            
            // Performance indicator badge
            Text(asset.formattedChangePercentage)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(asset.isPositive ? .green : .red)      // Color based on performance
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background((asset.isPositive ? Color.green : Color.red).opacity(0.1)) // Matching background tint
                .clipShape(RoundedRectangle(cornerRadius: 6))
        }
        .padding(16)
        .background(Color.white.opacity(0.05))                          // Card background
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

/// Section showing recent transaction history
/// Provides quick access to the user's latest trading activity
struct RecentTransactionsSection: View {
    @ObservedObject var viewModel: PortfolioViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section header
            Text("Recent Transactions")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
            
            // Transaction list
            VStack(spacing: 12) {
                ForEach(viewModel.transactions) { transaction in
                    TransactionRowView(transaction: transaction)
                }
            }
        }
    }
}

/// Individual transaction row displaying transaction details
/// Shows transaction type, date, amount, and asset information
struct TransactionRowView: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // Transaction type icon with color-coded background
            Image(systemName: transaction.type.icon)
                .font(.system(size: 16))
                .foregroundColor(.white)
                .frame(width: 36, height: 36)
                .background(transaction.type == .receive ? Color.green.opacity(0.2) : Color.blue.opacity(0.2))
                .clipShape(Circle())
            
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
                // Transaction amount with sign prefix
                Text(transaction.formattedAmount)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                // Asset symbol
                Text(transaction.asset)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(.vertical, 8)                              // Vertical spacing between rows
    }
}

/// Preview provider for SwiftUI canvas
#Preview {
    PortfolioDashboardView()
}
