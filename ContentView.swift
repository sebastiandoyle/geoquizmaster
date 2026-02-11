import SwiftUI

enum ScreenshotMode: String {
    case quiz, categories, progress, streak, paywall, none
}

struct ContentView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var subscriptionManager: SubscriptionManager

    var screenshotMode: ScreenshotMode {
        if let mode = ProcessInfo.processInfo.environment["SCREENSHOT_MODE"] {
            return ScreenshotMode(rawValue: mode) ?? .none
        }
        return .none
    }

    var body: some View {
        Group {
            switch screenshotMode {
            case .quiz:
                QuizScreenshotView()
            case .categories:
                CategoriesView()
            case .progress:
                ProgressDashboardView()
            case .streak:
                StreakCelebrationView()
            case .paywall:
                PaywallScreen(onComplete: {}, onSkip: {})
            case .none:
                if userProgress.hasCompletedOnboarding {
                    MainTabView()
                } else {
                    OnboardingView()
                }
            }
        }
    }
}

// Screenshot-specific views
struct QuizScreenshotView: View {
    @State private var selectedAnswer: String? = nil

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Progress bar
                HStack {
                    ForEach(0..<10, id: \.self) { index in
                        Rectangle()
                            .fill(index < 4 ? Color.geoGreen : (index == 4 ? Color.geoBlue : Color.gray.opacity(0.3)))
                            .frame(height: 4)
                            .cornerRadius(2)
                    }
                }
                .padding()

                Spacer()

                // Question
                VStack(spacing: 24) {
                    Text("Question 5 of 10")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("What is the capital of Japan?")
                        .font(.title2.bold())
                        .foregroundColor(.geoNavy)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    VStack(spacing: 12) {
                        ScreenshotAnswerButton(text: "Seoul", isSelected: false, isCorrect: nil)
                        ScreenshotAnswerButton(text: "Tokyo", isSelected: true, isCorrect: true)
                        ScreenshotAnswerButton(text: "Beijing", isSelected: false, isCorrect: nil)
                        ScreenshotAnswerButton(text: "Bangkok", isSelected: false, isCorrect: nil)
                    }
                    .padding(.horizontal)
                }

                Spacer()

                // Score
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.geoGreen)
                    Text("4 correct")
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Image(systemName: "flame.fill")
                        .foregroundColor(.geoOrange)
                    Text("5 day streak")
                        .font(.subheadline.weight(.medium))
                }
                .padding()
                .background(Color.geoSecondaryBackground)
            }
            .background(Color.geoBackground)
            .navigationTitle("Capitals Quiz")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ScreenshotAnswerButton: View {
    let text: String
    let isSelected: Bool
    let isCorrect: Bool?

    var body: some View {
        HStack {
            Text(text)
                .font(.body.weight(.medium))
                .foregroundColor(isSelected && isCorrect == true ? .white : .primary)
            Spacer()
            if isSelected && isCorrect == true {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.white)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected && isCorrect == true ? Color.geoGreen : Color.geoSecondaryBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected && isCorrect == true ? Color.geoGreen : Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

struct StreakCelebrationView: View {
    var body: some View {
        ZStack {
            Color.geoBackground.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                // Flame animation
                ZStack {
                    Circle()
                        .fill(Color.geoOrange.opacity(0.2))
                        .frame(width: 160, height: 160)

                    Image(systemName: "flame.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.geoOrange)
                }

                Text("🎉 Amazing!")
                    .font(.largeTitle.bold())
                    .foregroundColor(.geoNavy)

                Text("7 Day Streak!")
                    .font(.title.bold())
                    .foregroundColor(.geoOrange)

                Text("You're on fire! Keep learning every day.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Spacer()

                Button(action: {}) {
                    Text("Continue Learning")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.geoBlue)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            QuizHomeView()
                .tabItem {
                    Label("Play", systemImage: "play.circle.fill")
                }
                .tag(0)

            CategoriesView()
                .tabItem {
                    Label("Categories", systemImage: "square.grid.2x2.fill")
                }
                .tag(1)

            ProgressDashboardView()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar.fill")
                }
                .tag(2)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(3)
        }
        .tint(.geoBlue)
    }
}

#Preview {
    ContentView()
        .environmentObject(UserProgress())
        .environmentObject(SubscriptionManager())
}
