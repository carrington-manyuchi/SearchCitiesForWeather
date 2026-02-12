//
//  Weatherresponse.swift
//  SearchCitiesForWeather
//
//  Created by Manyuchi, Carrington C on 2026/02/12.
//

import Foundation

// MARK: - WeatherResponse
struct WeatherResponse: Codable {
    let location: Location
    let current: Current
}

struct Current: Codable {
    let tempC: Double
    let condition: Condition
    let feelsLikeC : Double
    
    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case feelsLikeC = "feelslike_c"
        case condition
       
    }
}

struct Condition: Codable {
    let text: String
    let icon: String
}

struct Location: Codable {
    let name: String
    let country: String
}

