//
//  ChartView.swift
//  cryptoPortfolio
//
//  Created by Ayush Yadav on 23/08/25.
//

import SwiftUI

struct ChartView: View {
    @State private var animateChart = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Background bars
                HStack(spacing: 8) {
                    ForEach(0..<8, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white.opacity(0.1))
                            .frame(height: CGFloat.random(in: 40...120))
                    }
                }
                .padding(.horizontal, 20)
                
                // Chart line with proper animation
                chartLine(in: geometry)
                    .trim(from: 0, to: animateChart ? 1 : 0)
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.green, Color.green.opacity(0.6)]),
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        style: StrokeStyle(lineWidth: 3, lineCap: .round)
                    )
                    .onAppear {
                        withAnimation(.easeInOut(duration: 2.0)) {
                            animateChart = true
                        }
                    }
                
                // Chart point
                Circle()
                    .fill(Color.white)
                    .frame(width: 10, height: 10)
                    .position(x: geometry.size.width * 0.75, y: geometry.size.height * 0.3)
                    .shadow(color: Color.green.opacity(0.5), radius: 4)
                    .opacity(animateChart ? 1 : 0)
                    .animation(.easeInOut(duration: 2.0).delay(1.5), value: animateChart)
            }
        }
    }
    
    private func chartLine(in geometry: GeometryProxy) -> Path {
        var path = Path()
        
        let width = geometry.size.width
        let height = geometry.size.height
        
        // Sample chart points
        let points: [CGPoint] = [
            CGPoint(x: width * 0.1, y: height * 0.8),
            CGPoint(x: width * 0.25, y: height * 0.7),
            CGPoint(x: width * 0.4, y: height * 0.6),
            CGPoint(x: width * 0.55, y: height * 0.5),
            CGPoint(x: width * 0.75, y: height * 0.3),
            CGPoint(x: width * 0.9, y: height * 0.4)
        ]
        
        if !points.isEmpty {
            path.move(to: points[0])
            
            for i in 1..<points.count {
                let previous = points[i-1]
                let current = points[i]
                
                let controlPoint1 = CGPoint(
                    x: previous.x + (current.x - previous.x) * 0.3,
                    y: previous.y
                )
                let controlPoint2 = CGPoint(
                    x: current.x - (current.x - previous.x) * 0.3,
                    y: current.y
                )
                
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

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ChartView()
            .frame(height: 200)
            .padding()
    }
}
