
import SwiftUI
internal import _LocationEssentials
//  WeatherHomeView.swift
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.
//
struct WeatherHomeView: View {
    @StateObject var locationManager = LocationManager()
    @StateObject var viewModel = WeatherViewModel()
    
    var body: some View {
        ZStack { // 1. ZStack principal para toda la pantalla
            // 2. Fondo siempre presente
            BackgroundView(condition: viewModel.weather?.weather.first?.main ?? "Default")
            
            VStack {
                if let weather = viewModel.weather {
                    // Contenido principal de la App
                    VStack(spacing: 5) {
                        Text(weather.name)
                            .font(.system(size: 35, weight: .medium))
                        
                        Text("\(Int(weather.main.temp))°")
                            .font(.system(size: 80, weight: .thin))
                        
                        Text(weather.weather.first?.description.capitalized ?? "")
                            .font(.title3)
                    }
                    .padding(.top, 50)
                    
                    Spacer()
                    
                    HStack(spacing: 20) {
                        WeatherDetailCard(icon: "humidity", title: "Humedad", value: "\(weather.main.humidity)%")
                        WeatherDetailCard(icon: "thermometer", title: "Sensación", value: "\(Int(weather.main.temp))°")
                    }
                    .padding()
                    
                } else {
                    // Botón si no hay datos y no está cargando
                    if !locationManager.isLoading && !viewModel.isLoading {
                        Button(action: { locationManager.requestLocation() }) {
                            Label("Obtener Clima Actual", systemImage: "location.fill")
                                .padding()
                                .background(.white.opacity(0.2))
                                .cornerRadius(10)
                        }
                    }
                }
            }
            .foregroundColor(.white)
            
            // 3. CAPA SUPERIOR: LoadingView con animación
            if locationManager.isLoading || viewModel.isLoading {
                LoadingView()
                    .transition(.opacity.combined(with: .scale)) // Transición más pro
                    .zIndex(1) // Asegura que esté por encima de todo
            }
        }
        .animation(.default, value: locationManager.isLoading || viewModel.isLoading)
        .onChange(of: locationManager.location) { oldLoc, newLoc in
            if let loc = newLoc {
                Task {
                    await viewModel.fetchWeather(lat: loc.latitude, lon: loc.longitude)
                }
            }
        }
    }
}
#Preview {
    WeatherHomeView()
        .preferredColorScheme(.dark)
}

