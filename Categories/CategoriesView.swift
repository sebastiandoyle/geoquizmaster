import SwiftUI

struct CategoriesView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @State private var showPaywall = false
    @State private var showQuiz = false
    @State private var selectedCategory: QuizCategory = .capitals

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header info
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Choose a Category")
                                .font(.headline)
                                .foregroundColor(.geoNavy)
                            Text("Test your knowledge across different topics")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)

                    // Categories grid
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(QuizCategory.allCases) { category in
                            CategoryCard(
                                category: category,
                                stats: userProgress.categoryStats[category],
                                isLocked: category.isPremium && !userProgress.isPremium && !subscriptionManager.isPremium,
                                onTap: {
                                    handleCategoryTap(category)
                                }
                            )
                        }
                    }
                    .padding(.horizontal)

                    // Premium banner for free users
                    if !userProgress.isPremium && !subscriptionManager.isPremium {
                        PremiumBanner(onUpgrade: { showPaywall = true })
                            .padding(.horizontal)
                            .padding(.top, 8)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Categories")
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

    private func handleCategoryTap(_ category: QuizCategory) {
        if category.isPremium && !userProgress.isPremium && !subscriptionManager.isPremium {
            showPaywall = true
        } else if userProgress.canTakeQuiz {
            selectedCategory = category
            showQuiz = true
        } else {
            showPaywall = true
        }
    }
}

struct CategoryCard: View {
    let category: QuizCategory
    let stats: CategoryStats?
    let isLocked: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                // Icon with lock overlay
                ZStack {
                    Circle()
                        .fill(category.color.opacity(0.2))
                        .frame(width: 64, height: 64)

                    Image(systemName: category.icon)
                        .font(.system(size: 28))
                        .foregroundColor(category.color)

                    if isLocked {
                        Circle()
                            .fill(Color.black.opacity(0.5))
                            .frame(width: 64, height: 64)

                        Image(systemName: "lock.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.white)
                    }
                }

                // Category name
                Text(category.rawValue)
                    .font(.headline)
                    .foregroundColor(.geoNavy)

                // Description
                Text(category.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                // Stats or PRO badge
                if isLocked {
                    HStack(spacing: 4) {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 10))
                        Text("PRO")
                            .font(.caption2.bold())
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(
                        LinearGradient(
                            colors: [Color.geoOrange, Color.geoOrange.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(8)
                } else if let stats = stats, stats.questionsAnswered > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 10))
                            .foregroundColor(.geoGreen)
                        Text("\(Int(stats.accuracy))% accuracy")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                } else {
                    Text("\(category.questionCount) questions")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .padding(.horizontal, 12)
            .background(Color.geoSecondaryBackground)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.05), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

struct PremiumBanner: View {
    let onUpgrade: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "crown.fill")
                    .foregroundColor(.geoYellow)
                Text("Unlock All Categories")
                    .font(.headline)
                    .foregroundColor(.geoNavy)
                Spacer()
            }

            Text("Get access to Countries, Flags, Borders, and Landmarks quizzes with unlimited daily plays.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)

            Button(action: onUpgrade) {
                Text("Upgrade to Premium")
                    .font(.subheadline.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        LinearGradient(
                            colors: [Color.geoBlue, Color.geoBlue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(
            LinearGradient(
                colors: [Color.geoYellow.opacity(0.1), Color.geoOrange.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.geoYellow.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    CategoriesView()
        .environmentObject(UserProgress())
        .environmentObject(SubscriptionManager())
}
