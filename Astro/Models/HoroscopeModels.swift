import Foundation

struct HoroscopeResponse: Codable {
    let dateRange: String?
    let currentDate: String?
    let description: String?
    let compatibility: String?
    let mood: String?
    let color: String?
    let luckyNumber: String?
    let luckyTime: String?
    
    enum CodingKeys: String, CodingKey {
        case dateRange = "date_range"
        case currentDate = "current_date"
        case description
        case compatibility
        case mood
        case color
        case luckyNumber = "lucky_number"
        case luckyTime = "lucky_time"
    }
}

struct NatalChartResponse: Codable {
    let ascendant: String
    let sun: String
    let moon: String
    let planets: [PlanetPosition]
}

struct PlanetPosition: Codable {
    let name: String
    let sign: String
    let degree: Double
}

struct AIGeneratedInsight: Codable {
    let insight: String
}
