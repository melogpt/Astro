import SwiftUI
import SwiftData

struct PaywallView: View {
    let profile: UserProfile
    @Environment(\.modelContext) private var modelContext
    @State private var selectedPlan = "Monthly"
    let plans = ["Weekly": "$2.99", "Monthly": "$8.99", "Yearly": "$49.99"]
    @State private var showSuccess = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 60))
                    .foregroundColor(Constants.Colors.goldText)
                    .padding(.top, 40)
                
                Text(profile.isPremium ? "Premium Active" : "Unlock the Universe")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                if !profile.isPremium {
                    Text("Get deep insights, transit analysis, and unlimited compatibility checks.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        FeatureRow(icon: "star.circle.fill", text: "Daily personalized AI insights")
                        FeatureRow(icon: "clock.fill", text: "Future transit analysis")
                        FeatureRow(icon: "heart.fill", text: "Unlimited compatibility reports")
                        FeatureRow(icon: "book.fill", text: "Detailed birth chart breakdown")
                    }
                    .padding()
                    
                    VStack(spacing: 15) {
                        ForEach(["Weekly", "Monthly", "Yearly"], id: \.self) { plan in
                            Button(action: { selectedPlan = plan }) {
                                HStack {
                                    Text(plan)
                                        .font(.headline)
                                    Spacer()
                                    Text(plans[plan]!)
                                        .bold()
                                }
                                .padding()
                                .background(selectedPlan == plan ? AnyShapeStyle(Constants.Colors.primaryGradient.opacity(0.3)) : AnyShapeStyle(Constants.Colors.cardBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(selectedPlan == plan ? Constants.Colors.accent : Color.clear, lineWidth: 2)
                                )
                                .cornerRadius(10)
                                .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(action: subscribe) {
                        Text("Subscribe Now")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Constants.Colors.primaryGradient)
                            .cornerRadius(16)
                            .shadow(color: Constants.Colors.accent.opacity(0.5), radius: 10, y: 5)
                            .padding(.horizontal)
                    }
                } else {
                    Text("You have full access to all AstroGuide premium features. Enjoy your journey through the stars!")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                        .padding()
                    Spacer()
                }
            }
            .background(Constants.Colors.backgroundGradient.ignoresSafeArea())
            .navigationBarHidden(true)
            .alert("Success", isPresented: $showSuccess) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your premium subscription is now active!")
            }
        }
    }
    
    private func subscribe() {
        // Mock purchase
        profile.isPremium = true
        try? modelContext.save()
        showSuccess = true
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .foregroundColor(Constants.Colors.goldText)
                .font(.title3)
            Text(text)
                .font(.subheadline)
        }
    }
}
