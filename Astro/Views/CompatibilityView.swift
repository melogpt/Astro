import SwiftUI

struct CompatibilityView: View {
    let signs = ["Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo", "Libra", "Scorpio", "Sagittarius", "Capricorn", "Aquarius", "Pisces"]
    
    @State private var sign1 = "Aries"
    @State private var sign2 = "Libra"
    @State private var score: Int?
    @State private var analysis: String?
    @State private var isLoading = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                HStack(spacing: 40) {
                    VStack {
                        Text("You")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Picker("Sign 1", selection: $sign1) {
                            ForEach(signs, id: \.self) {
                                Text($0).tag($0)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(Constants.Colors.goldText)
                    }
                    
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                        .font(.largeTitle)
                    
                    VStack {
                        Text("Partner")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Picker("Sign 2", selection: $sign2) {
                            ForEach(signs, id: \.self) {
                                Text($0).tag($0)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(Constants.Colors.goldText)
                    }
                }
                .padding()
                
                Button(action: calculateMatch) {
                    Text("Calculate Match")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Constants.Colors.primaryGradient)
                        .cornerRadius(16)
                        .shadow(color: Constants.Colors.accent.opacity(0.5), radius: 10, y: 5)
                }
                .padding(.horizontal)
                
                if isLoading {
                    ProgressView()
                } else if let score = score, let analysis = analysis {
                    VStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .stroke(lineWidth: 10)
                                .opacity(0.3)
                                .foregroundColor(Color.pink)
                            
                            Circle()
                                .trim(from: 0.0, to: CGFloat(score) / 100.0)
                                .stroke(style: StrokeStyle(lineWidth: 10, lineCap: .round, lineJoin: .round))
                                .foregroundColor(Color.pink)
                                .rotationEffect(Angle(degrees: 270.0))
                                .animation(.linear, value: score)
                            
                            Text("\(score)%")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }
                        .frame(width: 120, height: 120)
                        
                        Text(analysis)
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .padding()
                            .background(Constants.Colors.cardBackground)
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.1), lineWidth: 1))
                            .cornerRadius(16)
                    }
                    .padding()
                }
                
                Spacer()
            }
            .background(Constants.Colors.backgroundGradient.ignoresSafeArea())
            .navigationTitle("Compatibility")
        }
    }
    
    private func calculateMatch() {
        isLoading = true
        score = nil
        analysis = nil
        
        // Mock compatibility calculation
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            let baseScore = Int.random(in: 40...99)
            self.score = baseScore
            self.analysis = "The relationship between \(sign1) and \(sign2) has a strong potential for growth. Both of you will need to communicate openly to manage differences in pace."
            self.isLoading = false
        }
    }
}
