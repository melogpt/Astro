import SwiftUI

struct BirthChartView: View {
    let profile: UserProfile
    @State private var natalChart: NatalChartResponse?
    @State private var isLoading = true
    
    var body: some View {
        NavigationStack {
            ZStack {
                Constants.Colors.backgroundGradient.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 25) {
                        
                        // User info
                        VStack(spacing: 10) {
                            ZStack {
                                Circle()
                                    .fill(Constants.Colors.primaryGradient)
                                    .opacity(0.6)
                                    .frame(width: 120, height: 120)
                                    .blur(radius: 20)
                                
                                Image(systemName: "person.circle.fill") // Placeholder for actual avatar
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                    .foregroundColor(.white)
                            }
                            
                            Text("\(profile.name)'s Natal Chart")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            VStack(spacing: 5) {
                                Text("Born: Oct 24, 1992 • 08:15 AM") // Using static for visual representation as in design
                                    .font(.subheadline)
                                    .foregroundColor(Constants.Colors.accent)
                                Text("New York, NY")
                                    .font(.subheadline)
                                    .foregroundColor(Constants.Colors.accent)
                            }
                        }
                        .padding(.top, 20)
                        
                        // Big 3
                        HStack(spacing: 15) {
                            BigThreeCard(title: "SUN", sign: "Scorpio", icon: "sun.max") // Static to match the image, normally profile.sunSign
                            BigThreeCard(title: "MOON", sign: "Libra", icon: "moon.fill")
                            BigThreeCard(title: "RISING", sign: "Sagittarius", icon: "arrow.up")
                        }
                        .padding(.horizontal)
                        
                        // Planetary Placements
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Planetary Placements")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            VStack(spacing: 15) {
                                PlacementCard(
                                    icon: "sparkles", iconColor: Constants.Colors.accent,
                                    title: "Mercury in Scorpio", subtitle: "Communication & Intellect",
                                    description: "Your mind is deep and investigative. You seek truth beneath the surface and communicate with intensity."
                                )
                                
                                PlacementCard(
                                    icon: "heart.fill", iconColor: Constants.Colors.accent,
                                    title: "Venus in Virgo", subtitle: "Love & Values",
                                    description: "In love, you are practical and devoted. You show affection through service and attention to detail."
                                )
                                
                                // Premium Cards
                                PremiumPlacementCard(
                                    icon: "bolt.fill", title: "Mars in Cancer", subtitle: "Action & Desire",
                                    description: "Unlock full interpretation of Mars and other heavy hitters to understand your drive and energy..."
                                )
                                
                                PremiumPlacementCard(
                                    icon: "arrow.up.circle.fill", title: "Jupiter in Libra", subtitle: "Luck & Expansion",
                                    description: "Discover where your greatest luck lies and how your social circles contribute to growth..."
                                )
                            }
                            .padding(.horizontal)
                        }
                        
                        // Upgrade Banner
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Unlock Deep Analysis")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text("Get detailed aspects, house placements, and a full 25-page PDF report of your cosmic blueprint.")
                                .font(.subheadline)
                                .foregroundColor(Constants.Colors.accent)
                            
                            Button(action: {}) {
                                Text("Upgrade to Premium Report")
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(Constants.Colors.primaryGradient)
                                    .cornerRadius(16)
                                    .shadow(color: Constants.Colors.accent.opacity(0.5), radius: 10, x: 0, y: 5)
                            }
                        }
                        .padding()
                        .background(Constants.Colors.cardBackground)
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
                        .cornerRadius(20)
                        .padding(.horizontal)
                        .padding(.bottom, 30)
                    }
                }
            }
            .navigationTitle("Birth Chart")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "line.3.horizontal")
                        .foregroundColor(.white)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.white)
                }
            }
        }
    }
}

// Subcomponents

struct BigThreeCard: View {
    let title: String
    let sign: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(Constants.Colors.accent)
            
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(Constants.Colors.accent)
                .kerning(1.5)
            
            Text(sign)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Constants.Colors.cardBackground)
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
        .cornerRadius(20)
    }
}

struct PlacementCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    let description: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                ZStack {
                    Circle()
                        .fill(Constants.Colors.lightCardBackground)
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                        .font(.system(size: 16))
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(Constants.Colors.accent)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(Constants.Colors.textSecondary)
            }
            
            Text(description)
                .font(.subheadline)
                .foregroundColor(Constants.Colors.textSecondary)
                .lineSpacing(4)
        }
        .padding()
        .background(Constants.Colors.cardBackground)
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
        .cornerRadius(20)
    }
}

struct PremiumPlacementCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let description: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                ZStack {
                    Circle()
                        .fill(Constants.Colors.lightCardBackground)
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .foregroundColor(Constants.Colors.textSecondary.opacity(0.5)) // Grayed out
                        .font(.system(size: 16))
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(Constants.Colors.textSecondary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(Constants.Colors.lightCardBackground)
                }
                
                Spacer()
                
                // PREMIUM badge
                HStack(spacing: 4) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 10))
                    Text("PREMIUM")
                        .font(.system(size: 10, weight: .bold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Constants.Colors.primaryGradient)
                .cornerRadius(10)
            }
            
            Text(description)
                .font(.subheadline)
                .italic()
                .foregroundColor(Constants.Colors.textSecondary.opacity(0.6))
                .lineSpacing(4)
        }
        .padding()
        .background(Constants.Colors.cardBackground.opacity(0.5)) // Make card darker
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Constants.Colors.lightCardBackground.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5]))
        )
        .cornerRadius(20)
    }
}
