import SwiftUI
import SwiftData

struct OnboardingView: View {
    @Environment(\.modelContext) private var modelContext
    
    @State private var birthDate: Date = Date()
    @State private var birthTime: Date = Date()
    @State private var locationName: String = ""
    @State private var isSubmitting = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Constants.Colors.backgroundGradient.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {
                        Image("purple_galaxy") // Assuming the image is saved in Assets as purple_galaxy
                            .resizable()
                            .scaledToFill()
                            .frame(height: 130)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .padding(.horizontal)
                            .padding(.top, 10)
                        
                        VStack(spacing: 4) {
                            Text("Discover Your Cosmic Map")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                            
                            Text("Your birth chart is a snapshot of the sky at the exact moment you were born.")
                                .font(.subheadline)
                                .foregroundColor(Constants.Colors.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            // Date
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Birth Date")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.white)
                                
                                HStack {
                                    Image(systemName: "calendar")
                                        .foregroundColor(Constants.Colors.accent)
                                    DatePicker("", selection: $birthDate, displayedComponents: .date)
                                        .colorScheme(.dark)
                                        .labelsHidden()
                                        .accentColor(Constants.Colors.accent)
                                    Spacer()
                                }
                                .padding(.vertical, 10)
                                .padding(.horizontal, 16)
                                .background(Constants.Colors.cardBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                )
                            }
                            
                            // Time
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Birth Time")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.white)
                                
                                HStack {
                                    Image(systemName: "clock.fill")
                                        .foregroundColor(Constants.Colors.accent)
                                    DatePicker("", selection: $birthTime, displayedComponents: .hourAndMinute)
                                        .colorScheme(.dark)
                                        .labelsHidden()
                                        .accentColor(Constants.Colors.accent)
                                    Spacer()
                                }
                                .padding(.vertical, 10)
                                .padding(.horizontal, 16)
                                .background(Constants.Colors.cardBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                )
                            }
                            
                            // Location
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Birth Location")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.white)
                                
                                HStack {
                                    Image(systemName: "mappin.and.ellipse")
                                        .foregroundColor(Constants.Colors.accent)
                                    TextField("City, Country", text: $locationName)
                                        .foregroundColor(.white)
                                        .accentColor(Constants.Colors.accent)
                                }
                                .padding(.vertical, 10)
                                .padding(.horizontal, 16)
                                .background(Constants.Colors.cardBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                )
                                
                                Text("Precision is key for accurate planetary positions.")
                                    .font(.caption)
                                    .italic()
                                    .foregroundColor(Constants.Colors.textSecondary)
                                    .padding(.top, 2)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 20)
                    }
                }
                
                VStack(spacing: 20) {
                        Button(action: saveProfile) {
                            if isSubmitting {
                                ProgressView().tint(.white)
                            } else {
                                HStack {
                                    Text("Calculate My Chart")
                                        .fontWeight(.bold)
                                    Image(systemName: "sparkles")
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Constants.Colors.primaryGradient)
                                .cornerRadius(20)
                                .shadow(color: Constants.Colors.accent.opacity(0.4), radius: 10, y: 5)
                            }
                        }
                        .disabled(locationName.isEmpty)
                        .padding(.horizontal)
                        
                        // Dots logic placeholder
                        HStack(spacing: 8) {
                            Circle().fill(Constants.Colors.cardBackground).frame(width: 8, height: 8)
                            Circle().fill(Constants.Colors.primaryGradient).frame(width: 8, height: 8)
                            Circle().fill(Constants.Colors.cardBackground).frame(width: 8, height: 8)
                        }
                    }
                    .padding(.top, 10)
                    .padding(.bottom, 10)
                }
            }
            .navigationTitle("AstroGuide")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(.white)
                }
            }
        }
    }
    
    private func saveProfile() {
        isSubmitting = true
        Task {
            let newProfile = UserProfile(
                name: "Alex", // Mocked name based on Stitch design avatar
                birthDate: birthDate,
                birthTime: birthTime,
                latitude: 40.7128,
                longitude: -74.0060,
                locationName: locationName,
                isPremium: false
            )
            
            // Standard mock data
            let natalData = try? await AstroAPIService.shared.getNatalChart(
                date: "2000-01-01",
                time: "12:00",
                lat: newProfile.latitude,
                lon: newProfile.longitude
            )
            
            if let chart = natalData {
                newProfile.sunSign = chart.sun
                newProfile.moonSign = chart.moon
                newProfile.ascendant = chart.ascendant
            }
            
            await MainActor.run {
                modelContext.insert(newProfile)
                isSubmitting = false
            }
        }
    }
}
