import Foundation

@MainActor
class HomeViewModel: ObservableObject {
    @Published var todaysHoroscope: HoroscopeResponse?
    @Published var aiInsight: String = ""
    @Published var isLoading = true
    @Published var errorMessage: String?
    
    // Dependencies
    private let apiService = AstroAPIService.shared
    
    func fetchDailyData(for profile: UserProfile) {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let horoscope = try await apiService.getDailyHoroscope(sign: profile.sunSign)
                self.todaysHoroscope = horoscope
                
                // Fetch AI Insight
                let prompt = "Provide a 2 sentence personalized daily insight for someone with a \(profile.sunSign) sun, \(profile.moonSign) moon, and \(profile.ascendant) rising sign going about their day today."
                
                self.aiInsight = try await apiService.getAIInsight(prompt: prompt)
                
                self.isLoading = false
            } catch {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
            }
        }
    }
}
