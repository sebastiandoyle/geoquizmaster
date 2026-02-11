import SwiftUI

@main
struct GeoQuizMasterApp: App {
    @StateObject private var userProgress = UserProgress.load()
    @StateObject private var subscriptionManager = SubscriptionManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userProgress)
                .environmentObject(subscriptionManager)
                .onAppear {
                    setupScreenshotMode()
                }
        }
    }

    private func setupScreenshotMode() {
        guard let mode = ProcessInfo.processInfo.environment["SCREENSHOT_MODE"] else { return }

        switch mode {
        case "quiz":
            userProgress.hasCompletedOnboarding = true
            userProgress.isPremium = true
            userProgress.currentStreak = 7
            userProgress.totalQuestionsAnswered = 42
            userProgress.totalCorrectAnswers = 38
        case "categories":
            userProgress.hasCompletedOnboarding = true
            userProgress.isPremium = true
        case "progress":
            userProgress.hasCompletedOnboarding = true
            userProgress.isPremium = true
            userProgress.currentStreak = 15
            userProgress.longestStreak = 23
            userProgress.totalQuestionsAnswered = 847
            userProgress.totalCorrectAnswers = 762
            userProgress.categoryStats[.capitals] = CategoryStats(questionsAnswered: 320, correctAnswers: 288)
            userProgress.categoryStats[.flags] = CategoryStats(questionsAnswered: 210, correctAnswers: 189)
            userProgress.categoryStats[.countries] = CategoryStats(questionsAnswered: 180, correctAnswers: 158)
        case "streak":
            userProgress.hasCompletedOnboarding = true
            userProgress.isPremium = true
            userProgress.currentStreak = 7
        case "paywall":
            userProgress.hasCompletedOnboarding = false
        default:
            break
        }
    }
}
