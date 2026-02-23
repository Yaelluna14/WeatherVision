import Foundation
import WidgetKit
import CoreLocation
internal import Combine

//  WeatherViewModel.swift
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var weather: Weather?
    @Published var isLoading = false
    
    // Aquí es donde la magia ocurre
    func fetchWeather(lat: Double, lon: Double) async {
        isLoading = true
        
        let apiKey = "adf1a740bc9aa3b4e9ff4c83f92c8416"
        let urlString = "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedWeather = try JSONDecoder().decode(Weather.self, from: data)
            self.weather = decodedWeather
            saveToWidget(weather: decodedWeather)
            self.isLoading = false
        } catch {
            print("Error al descargar el clima: \(error)")
            self.isLoading = false
        }
        //saveToWidget(weather: weather!)
    }
    // TODO: El App Group está configurado pero el Widget no lee los datos.
    // Revisar la jerarquía de Bundles y el Target Membership de AppConfig.
    func saveToWidget(weather: Weather) {
        let groupID = AppConfig.groupID
        if let defaults = UserDefaults(suiteName: groupID) {
            defaults.set("CIUDAD_OK", forKey: "city")
            defaults.set(weather.main.temp, forKey: "temp")
            //defaults.set(weather.name, forKey: "city")
            //defaults.set(weather.main.temp, forKey: "temp")
            //defaults.set(weather.weather.first?.main ?? "Clear", forKey: "condition")
            defaults.synchronize()
          
            WidgetCenter.shared.reloadAllTimelines()
            //print("Datos enviados al Widget: \(weather.name)")
            print("✅ APP: Escribí CIUDAD_OK en el grupo \(groupID)")
        } else {
            print("ERROR: El App Group no se encontró")
        }
    }
}

