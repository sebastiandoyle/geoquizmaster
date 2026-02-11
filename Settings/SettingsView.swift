import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @State private var showPaywall = false

    var body: some View {
        NavigationView {
            List {
                // Premium section (for free users)
                if !userProgress.isPremium && !subscriptionManager.isPremium {
                    Section {
                        Button(action: { showPaywall = true }) {
                            HStack {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 24))
                                    .foregroundColor(.geoYellow)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Upgrade to Premium")
                                        .font(.headline)
                                        .foregroundColor(.primary)

                                    Text("Unlock all categories & unlimited quizzes")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }

                // Subscription management (for premium users)
                if userProgress.isPremium || subscriptionManager.isPremium {
                    Section("Subscription") {
                        HStack {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundColor(.geoGreen)
                            Text("Premium Active")
                            Spacer()
                        }

                        Button("Manage Subscription") {
                            if let url = URL(string: "https://apps.apple.com/account/subscriptions") {
                                UIApplication.shared.open(url)
                            }
                        }
                    }
                }

                // Account section
                Section("Account") {
                    Button(action: restorePurchases) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                                .foregroundColor(.geoBlue)
                            Text("Restore Purchases")
                                .foregroundColor(.primary)
                        }
                    }

                    Button(action: resetProgress) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.geoOrange)
                            Text("Reset Progress")
                                .foregroundColor(.primary)
                        }
                    }
                }

                // About section
                Section("About") {
                    Link(destination: URL(string: "https://sebastiandoyle.github.io/geoquizmaster-privacy/privacy-policy.html")!) {
                        HStack {
                            Image(systemName: "hand.raised.fill")
                                .foregroundColor(.geoBlue)
                            Text("Privacy Policy")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Link(destination: URL(string: "https://sebastiandoyle.github.io/geoquizmaster-privacy/privacy-policy.html")!) {
                        HStack {
                            Image(systemName: "doc.text.fill")
                                .foregroundColor(.geoBlue)
                            Text("Terms of Use")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.geoBlue)
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                }

                // Support section
                Section("Support") {
                    Link(destination: URL(string: "mailto:sebastian.doyle@outlook.com?subject=Geography%20Quiz%20Master%20Support")!) {
                        HStack {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.geoBlue)
                            Text("Contact Support")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Button(action: rateApp) {
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundColor(.geoYellow)
                            Text("Rate App")
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showPaywall) {
                PaywallScreen(
                    onComplete: { showPaywall = false },
                    onSkip: { showPaywall = false }
                )
            }
        }
    }

    private func restorePurchases() {
        Task {
            await subscriptionManager.restorePurchases()
            if subscriptionManager.isPremium {
                userProgress.isPremium = true
                userProgress.save()
            }
        }
    }

    private func resetProgress() {
        // Reset stats but keep premium status
        let wasPremium = userProgress.isPremium
        userProgress.currentStreak = 0
        userProgress.longestStreak = 0
        userProgress.totalQuestionsAnswered = 0
        userProgress.totalCorrectAnswers = 0
        userProgress.categoryStats = [:]
        userProgress.dailyQuizzesRemaining = 5
        userProgress.isPremium = wasPremium
        userProgress.save()
    }

    private func rateApp() {
        // Replace with actual App Store URL when available
        if let url = URL(string: "https://apps.apple.com/app/id0000000000") {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(UserProgress())
        .environmentObject(SubscriptionManager())
}
