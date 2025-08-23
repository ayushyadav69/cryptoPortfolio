//
//  ChartView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

/// A SwiftUI view that displays an animated cryptocurrency portfolio chart
/// Features smooth line animation with background bars and a highlighted point
struct ChartView: View {
    /// Controls the animation state of the chart line drawing
    @State private var animateChart = false
    
    var body: some View {
        // Use GeometryReader to get the container's dimensions for responsive chart drawing
        GeometryReader { geometry in
            ZStack {
                // Background bars section
                // Creates visual depth behind the main chart line
                HStack(spacing: 8) {
                    // Generate 8 bars with random heights to simulate background data
                    ForEach(0..<8, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white.opacity(0.1)) // Subtle white bars
                            .frame(height: CGFloat.random(in: 40...120)) // Random heights for visual variety
                    }
                }
                .padding(.horizontal, 20)
                
                // Main chart line with smooth animation
                chartLine(in: geometry)
                    .trim(from: 0, to: animateChart ? 1 : 0) // Animate line drawing from 0 to 100%
                    .stroke(
                        // Green gradient for positive growth indication
                        LinearGradient(
                            gradient: Gradient(colors: [Color.green, Color.green.opacity(0.6)]),
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        style: StrokeStyle(lineWidth: 3, lineCap: .round) // Smooth rounded line caps
                    )
                    .onAppear {
                        // Start line animation when view appears
                        withAnimation(.easeInOut(duration: 2.0)) {
                            animateChart = true
                        }
                    }
                
                // Highlight point on the chart line
                // Positioned at 75% width and 30% height to indicate current/latest value
                Circle()
                    .fill(Color.white)
                    .frame(width: 10, height: 10)
                    .position(x: geometry.size.width * 0.75, y: geometry.size.height * 0.3)
                    .shadow(color: Color.green.opacity(0.5), radius: 4) // Green glow effect
                    .opacity(animateChart ? 1 : 0) // Fade in after line animation
                    .animation(.easeInOut(duration: 2.0).delay(1.5), value: animateChart) // Delayed appearance
            }
        }
    }
    
    /// Creates a curved path representing the cryptocurrency price chart
    /// Uses Bezier curves for smooth transitions between data points
    /// - Parameter geometry: The geometry proxy containing container dimensions
    /// - Returns: A Path representing the chart line
    private func chartLine(in geometry: GeometryProxy) -> Path {
        var path = Path()
        
        let width = geometry.size.width
        let height = geometry.size.height
        
        // Sample chart points representing price movements over time
        // X values represent time progression (left to right)
        // Y values represent price levels (lower Y = higher price due to coordinate system)
        let points: [CGPoint] = [
            CGPoint(x: width * 0.1, y: height * 0.8),   // Starting point (low price)
            CGPoint(x: width * 0.25, y: height * 0.7),  // Small increase
            CGPoint(x: width * 0.4, y: height * 0.6),   // Continued growth
            CGPoint(x: width * 0.55, y: height * 0.5),  // Steady rise
            CGPoint(x: width * 0.75, y: height * 0.3),  // Peak value (highlighted point)
            CGPoint(x: width * 0.9, y: height * 0.4)    // Slight decline at end
        ]
        
        // Only draw if we have data points
        if !points.isEmpty {
            // Start the path at the first point
            path.move(to: points[0])
            
            // Create smooth curves between all consecutive points
            for i in 1..<points.count {
                let previous = points[i-1]
                let current = points[i]
                
                // Calculate control points for smooth Bezier curves
                // These points determine the curve's shape between data points
                let controlPoint1 = CGPoint(
                    x: previous.x + (current.x - previous.x) * 0.3, // 30% along X-axis from previous
                    y: previous.y // Maintain previous Y level
                )
                let controlPoint2 = CGPoint(
                    x: current.x - (current.x - previous.x) * 0.3, // 30% back from current on X-axis
                    y: current.y // Maintain current Y level
                )
                
                // Add the curved segment to the path
                path.addCurve(
                    to: current,
                    control1: controlPoint1,
                    control2: controlPoint2
                )
            }
        }
        
        return path
    }
}

/// Preview provider for SwiftUI canvas
/// Shows the chart on a black background similar to the app's dark theme
#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ChartView()
            .frame(height: 200)
            .padding()
    }
}
