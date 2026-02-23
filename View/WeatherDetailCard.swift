import SwiftUI

//  WeatherDetailCard.swift
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.
//

struct WeatherDetailCard: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
            Text(title)
                .font(.caption)
                .textCase(.uppercase)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(15)
    }
}
#Preview {
    HStack {
        WeatherDetailCard(icon: "wind", title: "Viento", value: "12 km/h")
        WeatherDetailCard(icon: "drop.fill", title: "Humedad", value: "85%")
    }
    .padding()
    .background(Color.blue.opacity(0.3))
}
