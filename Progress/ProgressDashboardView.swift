import SwiftUI

struct ProgressDashboardView: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Streak section
                    StreakDetailCard()

                    // Overall stats
                    OverallStatsCard()

                    // Category breakdown
                    CategoryStatsSection()

                    // Achievements preview
                    if userProgress.isPremium {
                        AchievementsPreview()
                    }
                }
                .padding()
            }
            .navigationTitle("Progress")
            .background(Color.geoBackground)
        }
    }
}

struct StreakDetailCard: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Daily Streak")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
            }

            HStack(spacing: 32) {
                // Current streak
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(Color.geoOrange.opacity(0.2))
                            .frame(width: 80, height: 80)

                        VStack(spacing: 2) {
                            Image(systemName: "flame.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.geoOrange)
                            Text("\(userProgress.currentStreak)")
                                .font(.title2.bold())
                                .foregroundColor(.geoOrange)
                        }
                    }
                    Text("Current")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // Best streak
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(Color.geoYellow.opacity(0.2))
                            .frame(width: 80, height: 80)

                        VStack(spacing: 2) {
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.geoYellow)
                            Text("\(userProgress.longestStreak)")
                                .font(.title2.bold())
                                .foregroundColor(.geoYellow)
                        }
                    }
                    Text("Best")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // Days active
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(Color.geoGreen.opacity(0.2))
                            .frame(width: 80, height: 80)

                        VStack(spacing: 2) {
                            Image(systemName: "calendar")
                                .font(.system(size: 24))
                                .foregroundColor(.geoGreen)
                            Text("\(userProgress.totalQuestionsAnswered / 10)")
                                .font(.title2.bold())
                                .foregroundColor(.geoGreen)
                        }
                    }
                    Text("Quizzes")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            // Streak protection info (premium)
            if userProgress.isPremium {
                HStack {
                    Image(systemName: "shield.fill")
                        .foregroundColor(.geoBlue)
                    Text("Streak protection active")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    if userProgress.hasProtectedStreakToday {
                        Text("Used today")
                            .font(.caption2)
                            .foregroundColor(.geoOrange)
                    } else {
                        Text("Available")
                            .font(.caption2)
                            .foregroundColor(.geoGreen)
                    }
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .geoCard()
    }
}

struct OverallStatsCard: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Overall Stats")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
            }

            HStack(spacing: 0) {
                StatColumn(
                    value: "\(userProgress.totalQuestionsAnswered)",
                    label: "Questions",
                    icon: "questionmark.circle.fill",
                    color: .geoBlue
                )

                Divider()
                    .frame(height: 60)

                StatColumn(
                    value: "\(userProgress.totalCorrectAnswers)",
                    label: "Correct",
                    icon: "checkmark.circle.fill",
                    color: .geoGreen
                )

                Divider()
                    .frame(height: 60)

                StatColumn(
                    value: userProgress.overallAccuracy.formattedPercentage,
                    label: "Accuracy",
                    icon: "percent",
                    color: .geoOrange
                )

                Divider()
                    .frame(height: 60)

                StatColumn(
                    value: "\(userProgress.totalScore)",
                    label: "Score",
                    icon: "star.fill",
                    color: .geoYellow
                )
            }
        }
        .padding()
        .geoCard()
    }
}

struct StatColumn: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)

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

struct CategoryStatsSection: View {
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Category Progress")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
            }

            ForEach(QuizCategory.allCases) { category in
                CategoryProgressRow(
                    category: category,
                    stats: userProgress.categoryStats[category]
                )
            }
        }
        .padding()
        .geoCard()
    }
}

struct CategoryProgressRow: View {
    let category: QuizCategory
    let stats: CategoryStats?

    var progress: Double {
        guard let stats = stats, stats.questionsAnswered > 0 else { return 0 }
        return min(Double(stats.questionsAnswered) / Double(category.questionCount), 1.0)
    }

    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Image(systemName: category.icon)
                .font(.system(size: 20))
                .foregroundColor(category.color)
                .frame(width: 32)

            // Name and progress bar
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(category.rawValue)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.primary)

                    Spacer()

                    if let stats = stats, stats.questionsAnswered > 0 {
                        Text("\(Int(stats.accuracy))%")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(category.color)
                    }
                }

                // Progress bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 6)
                            .cornerRadius(3)

                        Rectangle()
                            .fill(category.color)
                            .frame(width: geometry.size.width * progress, height: 6)
                            .cornerRadius(3)
                    }
                }
                .frame(height: 6)
            }

            // Questions count
            Text("\(stats?.questionsAnswered ?? 0)/\(category.questionCount)")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 50, alignment: .trailing)
        }
        .padding(.vertical, 8)
    }
}

struct AchievementsPreview: View {
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Achievements")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
                Text("Coming Soon")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 16) {
                AchievementBadge(icon: "star.fill", title: "First Quiz", isUnlocked: true)
                AchievementBadge(icon: "flame.fill", title: "7 Day Streak", isUnlocked: false)
                AchievementBadge(icon: "globe.americas.fill", title: "World Master", isUnlocked: false)
                AchievementBadge(icon: "crown.fill", title: "Perfect Score", isUnlocked: false)
            }
        }
        .padding()
        .geoCard()
    }
}

struct AchievementBadge: View {
    let icon: String
    let title: String
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(isUnlocked ? Color.geoYellow.opacity(0.2) : Color.gray.opacity(0.1))
                    .frame(width: 50, height: 50)

                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(isUnlocked ? .geoYellow : .gray.opacity(0.4))
            }

            Text(title)
                .font(.caption2)
                .foregroundColor(isUnlocked ? .primary : .secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ProgressDashboardView()
        .environmentObject(UserProgress())
}
