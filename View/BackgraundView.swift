import SwiftUI
//  BackgraundView.swift
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.

struct BackgroundView: View {
    let condition: String
    
    var body: some View {
        LinearGradient(
            colors: gradientColors,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .animation(.easeInOut(duration: 0.8), value: condition)
    }
    
    private var gradientColors: [Color] {
        switch condition.lowercased() {
        case "clear":
            return [Color.blue, Color.orange.opacity(0.8)]
        case "clouds":
            return [Color.gray, Color.blue.opacity(0.6)]
        case "rain", "drizzle", "thunderstorm":
            return [Color(hex: "1a2a6c"), Color(hex: "b21f1f").opacity(0.5)]
        default:
            return [Color.black, Color.gray]
        }
    }
}


#Preview {
    ZStack {
        BackgroundView(condition: "rain")
        Text("Prueba de Sol")
            .foregroundColor(.white)
    }
}
