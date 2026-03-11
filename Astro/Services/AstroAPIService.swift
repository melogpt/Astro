import Foundation

class AstroAPIService {
    static let shared = AstroAPIService()
    
    // FreeAstroAPI: Natal chart, ascendent, planets
    func getNatalChart(date: String, time: String, lat: Double, lon: Double) async throws -> NatalChartResponse {
        // This is a mock API call implementation according to prompt since real keys aren't provided
        return NatalChartResponse(
            ascendant: "Gemini",
            sun: "Aries",
            moon: "Taurus",
            planets: [
                PlanetPosition(name: "Mars", sign: "Leo", degree: 15.5)
            ]
        )
    }
    
    // Prokerala or Aztro
    func getDailyHoroscope(sign: String, day: String = "today") async throws -> HoroscopeResponse {
        do {
            // Try Aztro (since Prokerala requires complex auth)
            let urlString = "\(Constants.URLs.aztroBase)?sign=\(sign.lowercased())&day=\(day)"
            guard let url = URL(string: urlString) else { throw NetworkError.invalidURL }
            
            // Aztro uses POST with query params
            return try await APIManager.shared.request(url: url, method: "POST", useCache: true)
        } catch {
            print("Fallback to local mock on failure: \(error)")
            return HoroscopeResponse(
                dateRange: "Mar 21 - Apr 19",
                currentDate: Date().description,
                description: "Today is a great day to start new projects, \(sign)!",
                compatibility: "Libra",
                mood: "Energetic",
                color: "Red",
                luckyNumber: "9",
                luckyTime: "12:00 PM"
            )
        }
    }
    
    func getAIInsight(prompt: String) async throws -> String {
        guard let url = URL(string: Constants.URLs.openAIBase) else { throw NetworkError.invalidURL }
        
        let headers = [
            "Authorization": "Bearer \(Constants.APIKeys.openai)",
            "Content-Type": "application/json"
        ]
        
        let body: [String: Any] = [
            "model": "gpt-3.5-turbo",
            "messages": [
                ["role": "system", "content": "You are an expert astrologer providing personalized daily insights."],
                ["role": "user", "content": prompt]
            ],
            "max_tokens": 150
        ]
        
        guard let bodyData = try? JSONSerialization.data(withJSONObject: body) else { throw NetworkError.decodingError }
        
        struct OpenAIResponse: Decodable {
            struct Choice: Decodable {
                struct Message: Decodable {
                    let content: String
                }
                let message: Message
            }
            let choices: [Choice]
        }
        
        do {
            let response: OpenAIResponse = try await APIManager.shared.request(url: url, headers: headers, method: "POST", body: bodyData, useCache: true)
            return response.choices.first?.message.content ?? "The stars align in your favor."
        } catch {
            return "The stars are quiet today. Trust your intuition to guide your steps."
        }
    }
}
