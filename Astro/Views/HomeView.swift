import SwiftUI

struct HomeView: View {
    let profile: UserProfile
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Constants.Colors.backgroundGradient.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        
                        // Top Reading Card
                        ZStack(alignment: .bottomLeading) {
                            Image("galaxy")
                                .resizable()
                                .scaledToFill()
                                .frame(height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(LinearGradient(gradient: Gradient(colors: [.black.opacity(0.1), .black.opacity(0.8)]), startPoint: .top, endPoint: .bottom))
                                )
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("TODAY'S READING")
                                    .font(.caption)
                                    .fontWeight(.heavy)
                                    .tracking(1.5)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(Constants.Colors.primaryGradient)
                                    .cornerRadius(20)
                                    .foregroundColor(.white)
                                    .shadow(color: Constants.Colors.accent.opacity(0.6), radius: 10, x: 0, y: 5)
                                
                                Text(profile.sunSign)
                                    .font(.system(size: 34, weight: .bold))
                                    .foregroundColor(.white)
                                
                                Text("The Sun in your sign aligns with Mars, giving you the energy to tackle long-standing projects...")
                                    .font(.subheadline)
                                    .foregroundColor(Constants.Colors.textSecondary)
                                    .lineLimit(2)
                            }
                            .padding(20)
                        }
                        .padding(.horizontal)
                        .padding(.top, 10)
                        
                        // Lucky Numbers
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Image(systemName: "sparkles")
                                    .foregroundColor(Constants.Colors.accent)
                                Text("Your Lucky Numbers")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 15) {
                                    ForEach(["07", "19", "23", "42", "88"], id: \.self) { num in
                                        Text(num)
                                            .font(.headline)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .frame(width: 55, height: 55)
                                            .background(Constants.Colors.cardBackground)
                                            .clipShape(Circle())
                                            .shadow(color: Constants.Colors.accentSecondary.opacity(0.2), radius: 8, x: 0, y: 4)
                                            .overlay(
                                                Circle().stroke(Constants.Colors.primaryGradient, lineWidth: 2)
                                            )
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Daily Insights
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Text("Daily Insights")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Spacer()
                                Text("View all")
                                    .font(.subheadline)
                                    .foregroundColor(Constants.Colors.accent)
                            }
                            .padding(.horizontal)
                            
                            VStack(spacing: 12) {
                                InsightRow(icon: "heart.fill", color: Constants.Colors.accent, title: "Love & Romance", description: "Venus influences your house of relationships. A surprise encounter might spark new interest.")
                                InsightRow(icon: "briefcase.fill", color: Constants.Colors.accent, title: "Career & Finance", description: "Mercury is moving steady. It's a great day for contract signings or financial planning.")
                            }
                            .padding(.horizontal)
                        }
                        
                        // Current Transits Preview
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Current Transits")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            VStack(spacing: 0) {
                                TransitRowLocal(icon: "moon.fill", iconColor: .white, iconBg: Constants.Colors.accent, title: "Moon in Scorpio", description: "Intuition is heightened, secrets may surface.", degrees: "14° 22'")
                                Divider().background(Constants.Colors.lightCardBackground).padding(.leading, 60)
                                TransitRowLocal(icon: "sun.max.fill", iconColor: .white, iconBg: .orange, title: "Sun in Leo", description: "Peak of creative energy and self-expression.", degrees: "05° 11'")
                                Divider().background(Constants.Colors.lightCardBackground).padding(.leading, 60)
                                TransitRowLocal(icon: "wind", iconColor: .white, iconBg: .blue, title: "Mercury Retrograde", description: "Double-check communications and travel plans.", degrees: "28° 45'")
                            }
                            .background(Constants.Colors.cardBackground)
                            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
                            .cornerRadius(20)
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .navigationTitle("AstroGuide")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "line.3.horizontal")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Constants.Colors.cardBackground)
                        .clipShape(Circle())
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "bell.fill")
                        .foregroundColor(Constants.Colors.accent)
                        .padding(8)
                        .background(Constants.Colors.cardBackground)
                        .clipShape(Circle())
                }
            }
        }
        .onAppear {
            viewModel.fetchDailyData(for: profile)
        }
    }
}

// Subcomponents

struct InsightRow: View {
    let icon: String
    let color: Color
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Constants.Colors.lightCardBackground)
                    .frame(width: 50, height: 50)
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.title3)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(Constants.Colors.textSecondary)
                    .lineLimit(3)
            }
            Spacer()
        }
        .padding()
        .background(Constants.Colors.cardBackground)
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
        .cornerRadius(20)
    }
}

struct TransitRowLocal: View {
    let icon: String
    let iconColor: Color
    let iconBg: Color
    let title: String
    let description: String
    let degrees: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            ZStack {
                Circle()
                    .fill(iconBg)
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .foregroundColor(iconColor)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Text(description)
                    .font(.caption)
                    .foregroundColor(Constants.Colors.textSecondary)
            }
            Spacer()
            
            Text(degrees)
                .font(.caption)
                .foregroundColor(Constants.Colors.accent)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Constants.Colors.lightCardBackground)
                .cornerRadius(8)
        }
        .padding()
    }
}
