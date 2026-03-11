import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var profiles: [UserProfile]
    
    init() {
        // Configure standard tab bar appearance globally
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Constants.Colors.background) // Use our custom background
        
        // Define unselected/selected item colors
        let itemAppearance = UITabBarItemAppearance()
        itemAppearance.normal.iconColor = UIColor.systemGray
        itemAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.systemGray]
        
        itemAppearance.selected.iconColor = UIColor(Constants.Colors.accent)
        itemAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(Constants.Colors.accent)]
        
        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance
        
        UITabBar.appearance().standardAppearance = appearance
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
        
        // Navigation Bar styling
        let navAppearance = UINavigationBarAppearance()
        navAppearance.configureWithOpaqueBackground()
        navAppearance.backgroundColor = UIColor(Constants.Colors.background)
        navAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        
        UINavigationBar.appearance().standardAppearance = navAppearance
        UINavigationBar.appearance().compactAppearance = navAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
        if #available(iOS 15.0, *) {
            UINavigationBar.appearance().compactScrollEdgeAppearance = navAppearance
        }
    }
    
    var body: some View {
        if profiles.isEmpty {
            OnboardingView()
                .preferredColorScheme(.dark)
        } else {
            TabView {
                HomeView(profile: profiles.first!)
                    .tabItem {
                        Label("DAILY", systemImage: "sparkles")
                    }
                
                BirthChartView(profile: profiles.first!)
                    .tabItem {
                        Label("CHART", systemImage: "circles.hexagongrid")
                    }
                
                CompatibilityView()
                    .tabItem {
                        Label("MATCH", systemImage: "heart.fill")
                    }
                
                ProfileView(profile: profiles.first!)
                    .tabItem {
                        Label("SETUP", systemImage: "gearshape.fill")
                    }
            }
            .accentColor(Constants.Colors.accent)
            .preferredColorScheme(.dark)
        }
    }
}
