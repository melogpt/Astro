import SwiftUI

struct TransitView: View {
    let profile: UserProfile
    @State private var isShowingPaywall = false
    
    // Mock transit data
    let currentTransits = [
        ("Saturn in Pisces", "Focuses on structuring your dreams and intuition."),
        ("Jupiter in Taurus", "Brings expansion in material security and values."),
        ("Mars in Capricorn", "Drive and ambition reach their peak. Excellent time for career moves.")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Constants.Colors.backgroundGradient.ignoresSafeArea()
                
                if profile.isPremium {
                    ScrollView {
                        VStack(spacing: 20) {
                            Text("Current Planetary Transits")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                            
                            ForEach(currentTransits, id: \.0) { transit in
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(transit.0)
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundColor(Constants.Colors.goldText)
                                    Text(transit.1)
                                        .foregroundColor(.white)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Constants.Colors.cardBackground)
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.1), lineWidth: 1))
                                .cornerRadius(16)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                } else {
                    VStack(spacing: 20) {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("Premium Feature")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("Unlock transit analysis to see how exactly the current planetary motions are affecting your specific birth chart.")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 40)
                        
                        Button {
                            isShowingPaywall = true
                        } label: {
                            Text("Unlock Premium")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Constants.Colors.primaryGradient)
                                .cornerRadius(16)
                                .shadow(color: Constants.Colors.accent.opacity(0.5), radius: 10, x: 0, y: 5)
                                .padding(.horizontal, 40)
                        }
                    }
                }
            }
            .navigationTitle("Transits")
            .sheet(isPresented: $isShowingPaywall) {
                PaywallView(profile: profile)
            }
        }
    }
}
