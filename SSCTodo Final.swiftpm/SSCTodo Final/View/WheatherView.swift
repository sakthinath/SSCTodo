
import SwiftUI

// MARK: - Main Weather View
struct WeatherView: View {
    @StateObject private var weatherService = WeatherService()
    @State private var searchText = ""
    @State private var selectedCity = "London"
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background based on weather
                if let weather = weatherService.weather?.weather.first {
                    weather.backgroundColor
                        .ignoresSafeArea()
                } else {
                    Color.blue.opacity(0.1)
                        .ignoresSafeArea()
                }
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Search Bar
                        HStack {
                            TextField("Search city...", text: $searchText)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .submitLabel(.search)
                            
                            Button(action: searchWeather) {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.white)
                                    .padding(10)
                                    .background(Color.blue)
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.horizontal)
                        
                        // Default Cities Quick Select
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(Array(weatherService.defaultCities.keys).sorted(), id: \.self) { city in
                                    Button(action: {
                                        selectedCity = city
                                        weatherService.fetchWeatherForDefaultCity(city)
                                    }) {
                                        Text(city)
                                            .padding(.horizontal, 15)
                                            .padding(.vertical, 8)
                                            .background(selectedCity == city ? Color.blue : Color.gray.opacity(0.2))
                                            .foregroundColor(selectedCity == city ? .white : .primary)
                                            .cornerRadius(20)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        // Loading State
                        if weatherService.isLoading {
                            ProgressView()
                                .scaleEffect(1.5)
                                .padding()
                        }
                        
                        // Error Message
                        if let error = weatherService.errorMessage {
                            VStack {
                                Image(systemName: "exclamationmark.triangle")
                                    .font(.largeTitle)
                                    .foregroundColor(.red)
                                Text(error)
                                    .foregroundColor(.red)
                                    .multilineTextAlignment(.center)
                            }
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(10)
                            .padding()
                        }
                        
                        // Weather Display
                        if let weather = weatherService.weather {
                            WeatherCard(weather: weather)
                        }
                        
                        // Mock Data Button for Playgrounds testing
                        Button("Load Mock Data (For Testing)") {
                            weatherService.loadMockData()
                        }
                        .padding()
                        .background(Color.green.opacity(0.2))
                        .cornerRadius(10)
                        
                        Spacer()
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Weather Forecast")
            .onAppear {
                // Load default city on appear
                weatherService.fetchWeatherForDefaultCity(selectedCity)
            }
        }
    }
    
    private func searchWeather() {
        guard !searchText.isEmpty else { return }
        weatherService.fetchWeather(for: searchText)
        searchText = ""
    }
}

// MARK: - Weather Card Component
struct WeatherCard: View {
    let weather: WeatherResponse
    
    var body: some View {
        VStack(spacing: 15) {
            // City and Country
            VStack {
                Text(weather.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(weather.sys.country)
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            
            // Temperature
            VStack {
                Text(weather.main.tempFormatted)
                    .font(.system(size: 72, weight: .thin))
                
                Text("Feels like \(weather.main.feelsLikeFormatted)")
                    .foregroundColor(.secondary)
                
                Text(weather.weather.first?.description.capitalized ?? "")
                    .font(.title3)
                    .foregroundColor(.blue)
            }
            
            // Weather Icon
            if let iconName = weather.weather.first?.iconName {
                Image(systemName: iconName)
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                    .padding()
            }
            
            // Details Grid
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 20) {
                DetailCard(
                    title: "Humidity",
                    value: "\(weather.main.humidity)%",
                    icon: "humidity"
                )
                
                DetailCard(
                    title: "Wind",
                    value: "\(weather.wind.speed) m/s \(weather.wind.direction)",
                    icon: "wind"
                )
                
                DetailCard(
                    title: "Pressure",
                    value: "\(weather.main.pressure) hPa",
                    icon: "barometer"
                )
                
                DetailCard(
                    title: "Visibility",
                    value: "\(weather.visibility / 1000) km",
                    icon: "eye"
                )
                
                DetailCard(
                    title: "Min Temp",
                    value: String(format: "%.1f°", weather.main.temp_min),
                    icon: "thermometer.snowflake"
                )
                
                DetailCard(
                    title: "Max Temp",
                    value: String(format: "%.1f°", weather.main.temp_max),
                    icon: "thermometer.sun"
                )
            }
            .padding()
            
            // Sunrise/Sunset
            HStack(spacing: 30) {
                VStack {
                    Image(systemName: "sunrise")
                        .font(.title)
                    Text("Sunrise")
                        .font(.caption)
                    Text(formatTime(weather.sys.sunriseTime))
                }
                
                VStack {
                    Image(systemName: "sunset")
                        .font(.title)
                    Text("Sunset")
                        .font(.caption)
                    Text(formatTime(weather.sys.sunsetTime))
                }
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(15)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
                .shadow(radius: 10)
        )
        .padding(.horizontal)
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

// MARK: - Detail Card Component
struct DetailCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.blue.opacity(0.05))
        .cornerRadius(12)
    }
}

