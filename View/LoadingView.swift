import SwiftUI
//  LoadingView.swift
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .blur(radius: 10)
            
            VStack(spacing: 20) {
                ProgressView()
                    .scaleEffect(1.5)
                    .tint(.white)
                
                Text("Localizando satélites...")
                    .font(.headline)
                    .foregroundColor(.white)
                    .opacity(0.8)
            }
            .padding(40)
            .background(.ultraThinMaterial)
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.white.opacity(0.2), lineWidth: 1)
            )
        }
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.05).ignoresSafeArea() // Simula el fondo de la app
        LoadingView()
    }
}
