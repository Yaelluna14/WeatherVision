//  Weather.swift 
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.

struct Weather: Codable {
    let name: String
    let main: MainStats
    let weather: [WeatherDescription]
    
    struct MainStats: Codable {
        let temp: Double
        let humidity: Int
    }
    
    struct WeatherDescription: Codable {
        let main: String
        let description: String
        let icon: String
    }
}
extension Weather {
    static let mock = Weather(
        name: "Ciudad de México",
        main: MainStats(temp: 24.5, humidity: 45),
        weather: [WeatherDescription(main: "Clear", description: "Cielo despejado", icon: "01d")]
    )
}
