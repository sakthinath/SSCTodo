import SwiftUI

// MARK: - Weather Service
class WeatherService: ObservableObject {
    @Published var weather: WeatherResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // Get your free API key from: https://openweathermap.org/api
    private let apiKey = "84167cf01e0a4bf57c69707edc601b6b" // Replace with your actual API key
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"
    
    // Default cities for quick access
    let defaultCities = [
        "London": (lat: 51.5074, lon: -0.1278),
        "New York": (lat: 40.7128, lon: -74.0060),
        "Tokyo": (lat: 35.6762, lon: 139.6503),
        "Sydney": (lat: -33.8688, lon: 151.2093),
        "Mumbai": (lat: 19.0760, lon: 72.8777),
        "Dubai": (lat: 25.2048, lon: 55.2708),
        "Paris": (lat: 48.8566, lon: 2.3522),
        "Berlin": (lat: 52.5200, lon: 13.4050)
    ]
    
    // Fetch weather by city name
    func fetchWeather(for city: String) {
        isLoading = true
        errorMessage = nil
        
        let query = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        let urlString = "\(baseURL)?q=\(query)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }
        
        fetchWeather(from: url)
    }
    
    // Fetch weather by coordinates
    func fetchWeather(lat: Double, lon: Double) {
        isLoading = true
        errorMessage = nil
        
        let urlString = "\(baseURL)?lat=\(lat)&lon=\(lon)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }
        
        fetchWeather(from: url)
    }
    
    // Fetch weather for a default city
    func fetchWeatherForDefaultCity(_ cityName: String) {
        if let city = defaultCities[cityName] {
            fetchWeather(lat: city.lat, lon: city.lon)
        } else {
            fetchWeather(for: cityName)
        }
    }
    
    // Generic fetch method
    private func fetchWeather(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.errorMessage = "Network error: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else {
                    self?.errorMessage = "No data received"
                    return
                }
                
                // Print response for debugging in Playgrounds
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("API Response: \(jsonString.prefix(500))...")
                }
                
                do {
                    let decoder = JSONDecoder()
                    let weatherResponse = try decoder.decode(WeatherResponse.self, from: data)
                    self?.weather = weatherResponse
                } catch {
                    // Try to decode error message
                    if let errorResponse = try? JSONDecoder().decode(APIError.self, from: data) {
                        self?.errorMessage = "API Error: \(errorResponse.message)"
                    } else {
                        self?.errorMessage = "Failed to decode response: \(error.localizedDescription)"
                    }
                }
            }
        }.resume()
    }
    
    // Mock data for testing in Playgrounds
    func loadMockData() {
        let mockWeather = WeatherResponse(
            coord: Coordinates(lon: -0.1278, lat: 51.5074),
            weather: [Weather(id: 800, main: "Clear", description: "clear sky", icon: "01d")],
            main: Main(temp: 22.5, feels_like: 21.8, temp_min: 20.0, temp_max: 25.0, pressure: 1013, humidity: 65),
            visibility: 10000,
            wind: Wind(speed: 5.5, deg: 180),
            clouds: Clouds(all: 0),
            dt: Int(Date().timeIntervalSince1970),
            sys: Sys(country: "GB", sunrise: Int(Date().timeIntervalSince1970) - 36000, 
                     sunset: Int(Date().timeIntervalSince1970) + 36000),
            timezone: 0,
            id: 2643743,
            name: "London",
            cod: 200
        )
        
        self.weather = mockWeather
    }
}

struct APIError: Codable {
    let cod: String
    let message: String
}
