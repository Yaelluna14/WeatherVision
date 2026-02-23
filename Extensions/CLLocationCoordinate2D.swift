import CoreLocation
//  CLLocationCoordinate2D.swift 
//  WeatherVision
//
//  Created by Yael Luna on 20/02/26.

extension CLLocationCoordinate2D: Equatable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        return lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }
}
