import SwiftUI
import SwiftData
import UserNotifications

struct ProfileView: View {
    let profile: UserProfile
    @Environment(\.modelContext) private var modelContext
    @State private var showingResetAlert = false
    @State private var notificationsEnabled = false
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text(profile.name)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Text("\(profile.locationName)")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Constants.Colors.goldText)
                    }
                    .padding(.vertical)
                }
                .listRowBackground(Constants.Colors.cardBackground)
                
                Section("Cosmic Profile") {
                    ProfileBadgeRow(title: "Sun Sign", sign: profile.sunSign, icon: "sun.max.fill")
                    ProfileBadgeRow(title: "Moon Sign", sign: profile.moonSign, icon: "moon.stars.fill")
                    ProfileBadgeRow(title: "Ascendant", sign: profile.ascendant, icon: "arrow.up.circle.fill")
                }
                .listRowBackground(Constants.Colors.cardBackground)
                
                Section("Settings") {
                    Toggle("Daily Horoscope Notifications", isOn: $notificationsEnabled)
                        .onChange(of: notificationsEnabled) {
                            if notificationsEnabled {
                                requestNotificationPermission()
                            }
                        }
                        .foregroundColor(.white)
                    
                    if profile.isPremium {
                        HStack {
                            Text("Premium Status")
                                .foregroundColor(.white)
                            Spacer()
                            Text("Active")
                                .bold()
                                .foregroundColor(Constants.Colors.goldText)
                        }
                    } else {
                        NavigationLink("Upgrade to Premium") {
                            PaywallView(profile: profile)
                        }
                        .foregroundColor(Constants.Colors.accent)
                    }
                }
                .listRowBackground(Constants.Colors.cardBackground)
                
                Section {
                    Button("Delete Profile", role: .destructive) {
                        showingResetAlert = true
                    }
                }
                .listRowBackground(Constants.Colors.cardBackground)
            }
            .scrollContentBackground(.hidden)
            .background(Constants.Colors.backgroundGradient.ignoresSafeArea())
            .navigationTitle("Profile")
            .alert("Delete Profile", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    deleteProfile()
                }
            } message: {
                Text("Are you sure you want to delete your birth data? This action cannot be undone.")
            }
            .onAppear {
                checkNotificationStatus()
            }
        }
    }
    
    private func checkNotificationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.notificationsEnabled = settings.authorizationStatus == .authorized
            }
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            DispatchQueue.main.async {
                self.notificationsEnabled = granted
                if granted {
                    scheduleDailyNotification()
                }
            }
        }
    }
    
    private func scheduleDailyNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Your Daily Stars 🌟"
        content.body = "Your personalized daily horoscope and cosmic insights are ready!"
        content.sound = .default
        
        var dateComponents = DateComponents()
        dateComponents.hour = 8 // 8 AM everyday
        dateComponents.minute = 0
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "dailyHoroscope", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    private func deleteProfile() {
        modelContext.delete(profile)
        try? modelContext.save()
    }
}

struct ProfileBadgeRow: View {
    let title: String
    let sign: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Constants.Colors.goldText)
            Text(title)
                .foregroundColor(.white)
            Spacer()
            Text(sign)
                .foregroundColor(.gray)
        }
    }
}
