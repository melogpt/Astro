import Foundation
import SwiftUI

struct Constants {

    
    struct URLs {
        static let freeAstroBase = "https://free-astro-api.com/api/v1"
        static let prokeralaBase = "https://api.prokerala.com/v2/astrology"
        static let aztroBase = "https://aztro.sameerkumar.website"
        static let openAIBase = "https://api.openai.com/v1/chat/completions"
    }
    
    struct Colors {
        static let background = Color(red: 15/255, green: 10/255, blue: 35/255) // Deep space dark
        static let backgroundGradient = LinearGradient(colors: [Color(red: 25/255, green: 15/255, blue: 50/255), Color(red: 5/255, green: 5/255, blue: 20/255)], startPoint: .topLeading, endPoint: .bottomTrailing)
        static let cardBackground = Color(red: 35/255, green: 25/255, blue: 70/255).opacity(0.8) // Glassy deep purple
        static let lightCardBackground = Color(red: 60/255, green: 40/255, blue: 110/255).opacity(0.6)
        static let accent = Color(red: 170/255, green: 90/255, blue: 255/255) // Neon violet
        static let accentSecondary = Color(red: 0/255, green: 220/255, blue: 255/255) // Cyan magic
        static let primaryGradient = LinearGradient(colors: [accent, accentSecondary], startPoint: .topLeading, endPoint: .bottomTrailing)
        static let textPrimary = Color.white
        static let textSecondary = Color(red: 200/255, green: 195/255, blue: 225/255)
        static let goldText = Color(red: 255/255, green: 210/255, blue: 90/255)
    }
}
