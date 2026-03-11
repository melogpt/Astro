import Foundation
import SwiftData

@Model
final class UserProfile {
    var name: String
    var birthDate: Date
    var birthTime: Date
    var latitude: Double
    var longitude: Double
    var locationName: String
    var isPremium: Bool
    
    // Derived characteristics
    var sunSign: String
    var moonSign: String
    var ascendant: String
    
    init(name: String, birthDate: Date, birthTime: Date, latitude: Double, longitude: Double, locationName: String, isPremium: Bool = false) {
        self.name = name
        self.birthDate = birthDate
        self.birthTime = birthTime
        self.latitude = latitude
        self.longitude = longitude
        self.locationName = locationName
        self.isPremium = isPremium
        self.sunSign = "Aries" // Default, compute via API
        self.moonSign = "Taurus"
        self.ascendant = "Gemini"
    }
}
