# Crypto Portfolio iOS App

A modern, feature-rich cryptocurrency portfolio management app built with SwiftUI. Track your crypto investments, exchange currencies, and monitor your portfolio performance with beautiful animations and an intuitive dark-themed interface.

## 🎥 Demo

[*Screen recording will be added here - see instructions below*](https://github.com/user-attachments/assets/c8b82507-de25-4c43-838e-6286f04c2071)

## ✨ Features

### 📊 Portfolio Dashboard
- **Real-time Portfolio Value**: View your total portfolio value with live updates
- **Currency Toggle**: Switch between INR (Indian Rupees) and BTC display modes
- **Interactive Charts**: Animated portfolio performance charts with smooth line drawing
- **Time Range Filtering**: View performance across different time periods (1h, 8h, 1d, 1w, 1m, 6m, 1y)
- **Asset Overview**: Individual cryptocurrency holdings with performance indicators

### 💱 Exchange Functionality
- **Currency Conversion**: Exchange between BTC, ETH, and INR
- **Real-time Rates**: Live exchange rates with spread and gas fee calculations
- **Intuitive Interface**: Easy-to-use swap interface with currency selection
- **Transaction Details**: Transparent fee structure and final amount calculations

### 📝 Transaction Management
- **Transaction History**: Complete record of all portfolio activities
- **Quick Actions**: Send, Add, and Receive buttons for common operations
- **Transaction Types**: Support for receive, send, and exchange operations
- **Status Tracking**: Transaction status monitoring (completed, pending, failed)

### 🎨 Design & UX
- **Dark Theme**: Modern dark interface optimized for crypto trading
- **Smooth Animations**: Spring animations and smooth transitions throughout
- **Gradient Backgrounds**: Premium blue-purple gradients for visual appeal
- **Responsive Design**: Optimized for different iOS device sizes

## 🏗️ Architecture

### MVVM Pattern
The app follows the Model-View-ViewModel (MVVM) architectural pattern for clean separation of concerns:

- **Models**: Data structures for Portfolio, Asset, Transaction, Currency
- **Views**: SwiftUI views for each screen component
- **ViewModels**: Business logic and state management
- **Services**: Data service abstraction for easy testing and API integration

### Key Components

```
📁 Views/
├── ContentView.swift                 # Main tab navigation
├── PortfolioDashboardView.swift     # Analytics tab
├── ExchangeView.swift               # Exchange functionality
├── TransactionsSummaryView.swift    # Transaction history
├── ChartView.swift                  # Animated portfolio chart
└── WalletView.swift                 # Wallet management

📁 ViewModels/
├── PortfolioViewModel.swift         # Portfolio logic
├── ExchangeViewModel.swift          # Exchange calculations
└── TransactionViewModel.swift       # Transaction management

📁 Models/
├── Models.swift                     # Data models
└── DataService.swift               # Data service protocol

📁 App/
└── cryptoPortfolioApp.swift        # App entry point
```

## 🚀 Getting Started

### Prerequisites
- Xcode 15.0 or later
- iOS 17.0 or later
- macOS 14.0 or later (for development)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/crypto-portfolio-ios.git
cd crypto-portfolio-ios
```

2. Open the project in Xcode:
```bash
open cryptoPortfolio.xcodeproj
```

3. Select your target device or simulator

4. Build and run the project (⌘R)

## 📱 App Structure

### Tab Navigation
The app uses a tab-based navigation system with four main sections:

1. **Analytics** - Portfolio dashboard with charts and performance metrics
2. **Exchange** - Currency exchange and conversion functionality  
3. **Record** - Transaction history and quick actions
4. **Wallet** - Wallet management (placeholder for future features)

### Data Flow
- **MockDataService**: Provides sample data for development and testing
- **ObservableObject ViewModels**: Manage state and business logic
- **SwiftUI Views**: Reactive UI that updates automatically with data changes

## 🎯 Key Features Implementation

### Animated Chart
- Custom SwiftUI Path drawing with Bezier curves
- Smooth line animation with trim effects
- Background bars for visual depth
- Highlighted current value point

### Currency Exchange
- Real-time rate calculations
- Support for multiple cryptocurrencies
- Gas fee and spread calculations
- Intuitive swap functionality

### Portfolio Tracking
- Multi-currency display (INR/BTC toggle)
- Real-time value updates
- Performance indicators with color coding
- Asset-wise breakdown

## 🛠️ Development

### Mock Data
The app currently uses `MockDataService` for development and testing. Key mock data includes:

- **Portfolio Value**: ₹1,57,342.05 with +4.6% growth
- **Assets**: Bitcoin (₹75,62,502.14) and Ethereum (₹1,79,102.50)
- **Transactions**: Sample send/receive operations
- **Exchange Rates**: Live-like conversion rates

### Customization
To modify the app's appearance or add new features:

1. **Colors**: Update gradient colors in portfolio value cards
2. **Animations**: Modify spring animations in ViewModels
3. **Data**: Replace MockDataService with real API integration
4. **Assets**: Add new cryptocurrencies in the Currency model

## 🎨 Design System

### Color Palette
- **Background**: Black (#000000)
- **Cards**: White with 5% opacity (#FFFFFF0D)
- **Primary Gradient**: Blue (#4C6EF5) to Purple (#7C3AED)
- **Success**: Green (#10B981)
- **Text**: White with various opacities

### Typography
- **Large Values**: 36pt, Semibold
- **Headings**: 18pt, Semibold
- **Body**: 16pt, Medium
- **Captions**: 14pt, Regular

## 🚧 Future Enhancements

- [ ] Real API integration for live crypto data
- [ ] Push notifications for price alerts
- [ ] Advanced charting with technical indicators
- [ ] Multi-wallet support
- [ ] Biometric authentication
- [ ] Widget support for iOS home screen
- [ ] Apple Watch companion app

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📧 Contact

Your Name - [@yourusername](https://twitter.com/yourusername) - your.email@example.com

Project Link: [https://github.com/yourusername/crypto-portfolio-ios](https://github.com/yourusername/crypto-portfolio-ios)

---

⭐ Star this repo if you found it helpful!
