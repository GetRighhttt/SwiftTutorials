//: [Previous](@previous)
//: # Enumerations
//: An enumeration defines a type with a fixed set of cases. A switch over a local enum can list every case.

/// The weather conditions shown in a forecast.
enum Weather {
    case sun
    case rain
    case cloud
    case snow
    case wind

    /// The description shown in the forecast.
    var description: String {
        switch self {
        case .sun:
            "Sunny"
        case .rain:
            "Rainy"
        case .cloud:
            "Cloudy"
        case .snow:
            "Snowy"
        case .wind:
            "Windy"
        }
    }
}

let forecast: Weather = .sun
print(forecast.description) // Sunny

//: An associated value stores information with a particular case.

/// The result of loading a forecast.
enum ForecastResult {
    case loaded(Weather)
    case unavailable(reason: String)
}

/// Prints either the forecast or the reason it is unavailable.
func printForecast(_ result: ForecastResult) {
    switch result {
    case let .loaded(weather):
        print(weather.description)
    case let .unavailable(reason):
        print(reason)
    }
}

printForecast(.loaded(.cloud)) // Cloudy
printForecast(.unavailable(reason: "No forecast yet.")) // No forecast yet.

//: A raw value is assigned to a case at declaration time. Initializing from a raw value can fail.

/// A sport with a string used in stored data.
enum Sport: String {
    case basketball
    case football
    case soccer
    case baseball
}

print(Sport(rawValue: "basketball")?.rawValue ?? "Unknown") // basketball
print(Sport(rawValue: "tennis")?.rawValue ?? "Unknown") // Unknown

//: [Next](@next)
