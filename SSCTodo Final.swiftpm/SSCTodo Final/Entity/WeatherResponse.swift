
import Foundation
import SwiftUI

// MARK: - Weather Data Models
struct WeatherResponse: Codable {
    let coord: Coordinates
    let weather: [Weather]
    let main: Main
    let visibility: Int
    let wind: Wind
    let clouds: Clouds
    let dt: Int
    let sys: Sys
    let timezone: Int
    let id: Int
    let name: String
    let cod: Int
}

struct Coordinates: Codable {
    let lon: Double
    let lat: Double
}

struct Weather: Codable, Identifiable {
    let id: Int
    let main: String
    let description: String
    let icon: String
    
    var iconURL: URL? {
        URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png")
    }
    
    var iconName: String {
        switch id {
        case 200...232: return "cloud.bolt"
        case 300...321: return "cloud.drizzle"
        case 500...531: return "cloud.rain"
        case 600...622: return "cloud.snow"
        case 701...781: return "cloud.fog"
        case 800: return "sun.max"
        case 801...804: return "cloud"
        default: return "questionmark.circle"
        }
    }
    
    var backgroundColor: Color {
        switch id {
        case 800: return Color.blue.opacity(0.2) // Clear sky
        case 801...804: return Color.gray.opacity(0.2) // Clouds
        case 200...232: return Color.purple.opacity(0.2) // Thunderstorm
        case 300...531: return Color.blue.opacity(0.3) // Rain/Drizzle
        case 600...622: return Color.blue.opacity(0.1) // Snow
        default: return Color.gray.opacity(0.1)
        }
    }
}

struct Main: Codable {
    let temp: Double
    let feels_like: Double
    let temp_min: Double
    let temp_max: Double
    let pressure: Int
    let humidity: Int
    
    var tempFormatted: String {
        String(format: "%.1f°", temp)
    }
    
    var feelsLikeFormatted: String {
        String(format: "%.1f°", feels_like)
    }
}

struct Wind: Codable {
    let speed: Double
    let deg: Int
    
    var direction: String {
        switch deg {
        case 0...22, 338...360: return "N"
        case 23...67: return "NE"
        case 68...112: return "E"
        case 113...157: return "SE"
        case 158...202: return "S"
        case 203...247: return "SW"
        case 248...292: return "W"
        case 293...337: return "NW"
        default: return "N/A"
        }
    }
}

struct Clouds: Codable {
    let all: Int
}

struct Sys: Codable {
    let country: String
    let sunrise: Int
    let sunset: Int
    
    var sunriseTime: Date {
        Date(timeIntervalSince1970: TimeInterval(sunrise))
    }
    
    var sunsetTime: Date {
        Date(timeIntervalSince1970: TimeInterval(sunset))
    }
}
