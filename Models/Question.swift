import Foundation

struct Question: Identifiable, Codable {
    let id: UUID
    let category: QuizCategory
    let questionText: String
    let correctAnswer: String
    let wrongAnswers: [String]
    let difficulty: Difficulty
    let region: Region?
    let imageAsset: String?

    enum Difficulty: String, Codable {
        case easy, medium, hard

        var pointMultiplier: Int {
            switch self {
            case .easy: return 1
            case .medium: return 2
            case .hard: return 3
            }
        }
    }

    var allAnswers: [String] {
        (wrongAnswers + [correctAnswer]).shuffled()
    }

    init(
        id: UUID = UUID(),
        category: QuizCategory,
        questionText: String,
        correctAnswer: String,
        wrongAnswers: [String],
        difficulty: Difficulty = .medium,
        region: Region? = nil,
        imageAsset: String? = nil
    ) {
        self.id = id
        self.category = category
        self.questionText = questionText
        self.correctAnswer = correctAnswer
        self.wrongAnswers = wrongAnswers
        self.difficulty = difficulty
        self.region = region
        self.imageAsset = imageAsset
    }
}

struct QuizSession: Identifiable {
    let id: UUID
    let category: QuizCategory
    var questions: [Question]
    var currentQuestionIndex: Int = 0
    var correctAnswers: Int = 0
    var wrongAnswers: Int = 0
    var startTime: Date
    var endTime: Date?

    var currentQuestion: Question? {
        guard currentQuestionIndex < questions.count else { return nil }
        return questions[currentQuestionIndex]
    }

    var isComplete: Bool {
        currentQuestionIndex >= questions.count
    }

    var accuracy: Double {
        let total = correctAnswers + wrongAnswers
        guard total > 0 else { return 0 }
        return Double(correctAnswers) / Double(total) * 100
    }

    var score: Int {
        correctAnswers * 10
    }

    init(category: QuizCategory, questions: [Question]) {
        self.id = UUID()
        self.category = category
        self.questions = questions
        self.startTime = Date()
    }

    mutating func answerQuestion(correctly: Bool) {
        if correctly {
            correctAnswers += 1
        } else {
            wrongAnswers += 1
        }
        currentQuestionIndex += 1

        if isComplete {
            endTime = Date()
        }
    }
}
