import Foundation
import SwiftUI

struct CategoryStats: Codable, Equatable {
    var questionsAnswered: Int = 0
    var correctAnswers: Int = 0

    var accuracy: Double {
        guard questionsAnswered > 0 else { return 0 }
        return Double(correctAnswers) / Double(questionsAnswered) * 100
    }

    init(questionsAnswered: Int = 0, correctAnswers: Int = 0) {
        self.questionsAnswered = questionsAnswered
        self.correctAnswers = correctAnswers
    }
}

class UserProgress: ObservableObject, Codable {
    @Published var hasCompletedOnboarding: Bool = false
    @Published var isPremium: Bool = false
    @Published var preferredRegions: Set<Region> = []
    @Published var learningGoal: LearningGoal = .generalKnowledge

    // Quiz limits
    @Published var dailyQuizzesRemaining: Int = 5
    @Published var lastQuizResetDate: Date = Date()

    // Streak
    @Published var currentStreak: Int = 0
    @Published var longestStreak: Int = 0
    @Published var lastActivityDate: Date?
    @Published var hasProtectedStreakToday: Bool = false

    // Statistics
    @Published var totalQuestionsAnswered: Int = 0
    @Published var totalCorrectAnswers: Int = 0
    @Published var categoryStats: [QuizCategory: CategoryStats] = [:]

    // Codable conformance
    enum CodingKeys: String, CodingKey {
        case hasCompletedOnboarding, isPremium, preferredRegions, learningGoal
        case dailyQuizzesRemaining, lastQuizResetDate
        case currentStreak, longestStreak, lastActivityDate, hasProtectedStreakToday
        case totalQuestionsAnswered, totalCorrectAnswers, categoryStats
    }

    init() {}

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        hasCompletedOnboarding = try container.decodeIfPresent(Bool.self, forKey: .hasCompletedOnboarding) ?? false
        isPremium = try container.decodeIfPresent(Bool.self, forKey: .isPremium) ?? false
        preferredRegions = try container.decodeIfPresent(Set<Region>.self, forKey: .preferredRegions) ?? []
        learningGoal = try container.decodeIfPresent(LearningGoal.self, forKey: .learningGoal) ?? .generalKnowledge
        dailyQuizzesRemaining = try container.decodeIfPresent(Int.self, forKey: .dailyQuizzesRemaining) ?? 5
        lastQuizResetDate = try container.decodeIfPresent(Date.self, forKey: .lastQuizResetDate) ?? Date()
        currentStreak = try container.decodeIfPresent(Int.self, forKey: .currentStreak) ?? 0
        longestStreak = try container.decodeIfPresent(Int.self, forKey: .longestStreak) ?? 0
        lastActivityDate = try container.decodeIfPresent(Date.self, forKey: .lastActivityDate)
        hasProtectedStreakToday = try container.decodeIfPresent(Bool.self, forKey: .hasProtectedStreakToday) ?? false
        totalQuestionsAnswered = try container.decodeIfPresent(Int.self, forKey: .totalQuestionsAnswered) ?? 0
        totalCorrectAnswers = try container.decodeIfPresent(Int.self, forKey: .totalCorrectAnswers) ?? 0
        categoryStats = try container.decodeIfPresent([QuizCategory: CategoryStats].self, forKey: .categoryStats) ?? [:]
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(hasCompletedOnboarding, forKey: .hasCompletedOnboarding)
        try container.encode(isPremium, forKey: .isPremium)
        try container.encode(preferredRegions, forKey: .preferredRegions)
        try container.encode(learningGoal, forKey: .learningGoal)
        try container.encode(dailyQuizzesRemaining, forKey: .dailyQuizzesRemaining)
        try container.encode(lastQuizResetDate, forKey: .lastQuizResetDate)
        try container.encode(currentStreak, forKey: .currentStreak)
        try container.encode(longestStreak, forKey: .longestStreak)
        try container.encode(lastActivityDate, forKey: .lastActivityDate)
        try container.encode(hasProtectedStreakToday, forKey: .hasProtectedStreakToday)
        try container.encode(totalQuestionsAnswered, forKey: .totalQuestionsAnswered)
        try container.encode(totalCorrectAnswers, forKey: .totalCorrectAnswers)
        try container.encode(categoryStats, forKey: .categoryStats)
    }

    // MARK: - Daily Limit Logic

    var canTakeQuiz: Bool {
        isPremium || dailyQuizzesRemaining > 0
    }

    func resetDailyLimitIfNeeded() {
        let calendar = Calendar.current
        if !calendar.isDateInToday(lastQuizResetDate) {
            dailyQuizzesRemaining = 5
            lastQuizResetDate = Date()
            hasProtectedStreakToday = false
        }
    }

    func useQuizAttempt() {
        if !isPremium {
            dailyQuizzesRemaining = max(0, dailyQuizzesRemaining - 1)
        }
    }

    // MARK: - Streak Logic

    func updateStreak() {
        let calendar = Calendar.current

        if let lastDate = lastActivityDate {
            if calendar.isDateInYesterday(lastDate) {
                // Consecutive day - increment streak
                currentStreak += 1
            } else if !calendar.isDateInToday(lastDate) {
                // Streak broken (unless protected)
                if isPremium && !hasProtectedStreakToday {
                    // Premium users can protect once per day
                    hasProtectedStreakToday = true
                } else if !isPremium {
                    currentStreak = 1
                }
            }
            // If same day, streak stays the same
        } else {
            // First activity ever
            currentStreak = 1
        }

        longestStreak = max(longestStreak, currentStreak)
        lastActivityDate = Date()
        save()
    }

    // MARK: - Stats Update

    func recordQuizResult(category: QuizCategory, correct: Int, total: Int) {
        totalQuestionsAnswered += total
        totalCorrectAnswers += correct

        var stats = categoryStats[category] ?? CategoryStats()
        stats.questionsAnswered += total
        stats.correctAnswers += correct
        categoryStats[category] = stats

        updateStreak()
        save()
    }

    // MARK: - Persistence

    static let saveKey = "UserProgress"

    func save() {
        if let encoded = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(encoded, forKey: Self.saveKey)
        }
    }

    static func load() -> UserProgress {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            decoded.resetDailyLimitIfNeeded()
            return decoded
        }
        return UserProgress()
    }

    // MARK: - Computed Properties

    var overallAccuracy: Double {
        guard totalQuestionsAnswered > 0 else { return 0 }
        return Double(totalCorrectAnswers) / Double(totalQuestionsAnswered) * 100
    }

    var totalScore: Int {
        totalCorrectAnswers * 10
    }
}
