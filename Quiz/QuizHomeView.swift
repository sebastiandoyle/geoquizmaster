import SwiftUI

struct QuizHomeView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @State private var showQuiz = false
    @State private var showPaywall = false
    @State private var selectedCategory: QuizCategory = .capitals

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Daily streak card
                    StreakCard()
                        .padding(.horizontal)

                    // Quiz limit banner (for free users)
                    if !userProgress.isPremium {
                        QuizLimitBanner(onUpgrade: { showPaywall = true })
                            .padding(.horizontal)
                    }

                    // Quick play section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Quick Play")
                            .font(.headline)
                            .foregroundColor(.geoNavy)
                            .padding(.horizontal)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(QuizCategory.allCases) { category in
                                    QuickPlayCard(
                                        category: category,
                                        isLocked: category.isPremium && !userProgress.isPremium,
                                        onTap: {
                                            if category.isPremium && !userProgress.isPremium {
                                                showPaywall = true
                                            } else if userProgress.canTakeQuiz {
                                                selectedCategory = category
                                                showQuiz = true
                                            } else {
                                                showPaywall = true
                                            }
                                        }
                                    )
                                }
                            }
                            .padding(.horizontal)
                        }
                    }

                    // Daily challenge
                    DailyChallengeCard(
                        onStart: {
                            if userProgress.canTakeQuiz {
                                selectedCategory = .capitals
                                showQuiz = true
                            } else {
                                showPaywall = true
                            }
                        }
                    )
                    .padding(.horizontal)

                    // Stats preview
                    StatsPreviewCard()
                        .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Geography Quiz")
            .fullScreenCover(isPresented: $showQuiz) {
                QuizView(category: selectedCategory)
            }
            .sheet(isPresented: $showPaywall) {
                PaywallScreen(
                    onComplete: { showPaywall = false },
                    onSkip: { showPaywall = false }
                )
            }
        }
    }
}

struct StreakCard: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        HStack(spacing: 16) {
            // Flame icon
            ZStack {
                Circle()
                    .fill(Color.geoOrange.opacity(0.2))
                    .frame(width: 56, height: 56)

                Image(systemName: "flame.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.geoOrange)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("\(userProgress.currentStreak) Day Streak")
                    .font(.headline)
                    .foregroundColor(.geoNavy)

                Text(userProgress.currentStreak > 0
                    ? "Keep it going!"
                    : "Start your streak today!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            if userProgress.currentStreak > 0 {
                VStack(spacing: 2) {
                    Text("Best")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Text("\(userProgress.longestStreak)")
                        .font(.title3.bold())
                        .foregroundColor(.geoOrange)
                }
            }
        }
        .padding()
        .geoCard()
    }
}

struct QuizLimitBanner: View {
    @EnvironmentObject var userProgress: UserProgress
    let onUpgrade: () -> Void

    var body: some View {
        HStack {
            Image(systemName: "bolt.fill")
                .foregroundColor(.geoYellow)

            Text("\(userProgress.dailyQuizzesRemaining) free quizzes left today")
                .font(.subheadline)

            Spacer()

            Button("Go Unlimited") {
                onUpgrade()
            }
            .font(.caption.bold())
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.geoBlue)
            .cornerRadius(12)
        }
        .padding()
        .background(Color.geoYellow.opacity(0.15))
        .cornerRadius(12)
    }
}

struct QuickPlayCard: View {
    let category: QuizCategory
    let isLocked: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(category.color.opacity(0.2))
                        .frame(width: 60, height: 60)

                    Image(systemName: category.icon)
                        .font(.system(size: 28))
                        .foregroundColor(category.color)

                    if isLocked {
                        Circle()
                            .fill(Color.black.opacity(0.4))
                            .frame(width: 60, height: 60)

                        Image(systemName: "lock.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    }
                }

                Text(category.rawValue)
                    .font(.caption.weight(.medium))
                    .foregroundColor(.primary)
            }
            .frame(width: 90)
            .padding(.vertical, 16)
            .background(Color.geoSecondaryBackground)
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }
}

struct DailyChallengeCard: View {
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "star.fill")
                    .foregroundColor(.geoYellow)
                Text("Daily Challenge")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
                Text("10 Questions")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Text("Test your knowledge with today's quiz and build your streak!")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Button(action: onStart) {
                Text("Start Challenge")
                    .font(.subheadline.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.geoBlue)
                    .cornerRadius(10)
            }
        }
        .padding()
        .geoCard()
    }
}

struct StatsPreviewCard: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Your Progress")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
                NavigationLink("See All") {
                    ProgressDashboardView()
                }
                .font(.subheadline)
                .foregroundColor(.geoBlue)
            }

            HStack(spacing: 20) {
                StatItem(
                    icon: "checkmark.circle.fill",
                    value: "\(userProgress.totalCorrectAnswers)",
                    label: "Correct"
                )
                StatItem(
                    icon: "questionmark.circle.fill",
                    value: "\(userProgress.totalQuestionsAnswered)",
                    label: "Answered"
                )
                StatItem(
                    icon: "percent",
                    value: userProgress.overallAccuracy.formattedPercentage,
                    label: "Accuracy"
                )
            }
        }
        .padding()
        .geoCard()
    }
}

struct StatItem: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.geoBlue)

            Text(value)
                .font(.headline)
                .foregroundColor(.geoNavy)

            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    QuizHomeView()
        .environmentObject(UserProgress())
        .environmentObject(SubscriptionManager())
}
