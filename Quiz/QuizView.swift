import SwiftUI

struct QuizView: View {
    @EnvironmentObject var userProgress: UserProgress
    @Environment(\.dismiss) private var dismiss

    let category: QuizCategory
    @State private var session: QuizSession
    @State private var selectedAnswer: String?
    @State private var showResult = false
    @State private var isCorrect = false
    @State private var showSummary = false

    init(category: QuizCategory) {
        self.category = category
        let questions = GeographyData.generateQuiz(category: category, count: 10)
        _session = State(initialValue: QuizSession(category: category, questions: questions))
    }

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [category.color.opacity(0.1), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.secondary)
                            .padding(10)
                            .background(Color.geoSecondaryBackground)
                            .clipShape(Circle())
                    }

                    Spacer()

                    // Progress
                    Text("\(session.currentQuestionIndex + 1)/\(session.questions.count)")
                        .font(.headline)
                        .foregroundColor(.geoNavy)

                    Spacer()

                    // Score
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.geoGreen)
                        Text("\(session.correctAnswers)")
                            .fontWeight(.semibold)
                    }
                    .font(.subheadline)
                }
                .padding()

                // Progress bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 6)
                            .cornerRadius(3)

                        Rectangle()
                            .fill(category.color)
                            .frame(
                                width: geometry.size.width * CGFloat(session.currentQuestionIndex) / CGFloat(session.questions.count),
                                height: 6
                            )
                            .cornerRadius(3)
                            .animation(.spring(), value: session.currentQuestionIndex)
                    }
                }
                .frame(height: 6)
                .padding(.horizontal)

                Spacer()

                if let question = session.currentQuestion {
                    // Question card
                    VStack(spacing: 24) {
                        // Category icon
                        ZStack {
                            Circle()
                                .fill(category.color.opacity(0.2))
                                .frame(width: 80, height: 80)

                            Image(systemName: category.icon)
                                .font(.system(size: 36))
                                .foregroundColor(category.color)
                        }

                        // Question text
                        Text(question.questionText)
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.geoNavy)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)

                        // Answer options
                        VStack(spacing: 12) {
                            ForEach(question.allAnswers, id: \.self) { answer in
                                AnswerButton(
                                    answer: answer,
                                    isSelected: selectedAnswer == answer,
                                    isCorrect: showResult ? answer == question.correctAnswer : nil,
                                    isWrong: showResult && selectedAnswer == answer && answer != question.correctAnswer,
                                    onTap: { selectAnswer(answer) }
                                )
                            }
                        }
                        .padding(.horizontal, 24)
                        .disabled(showResult)
                    }
                }

                Spacer()

                // Next button (when showing result)
                if showResult {
                    Button(action: nextQuestion) {
                        Text(session.currentQuestionIndex < session.questions.count - 1 ? "Next Question" : "See Results")
                            .geoPrimaryButton()
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
        }
        .sheet(isPresented: $showSummary) {
            QuizResultView(session: session)
        }
    }

    private func selectAnswer(_ answer: String) {
        guard let question = session.currentQuestion else { return }

        selectedAnswer = answer
        isCorrect = answer == question.correctAnswer

        withAnimation(.spring()) {
            showResult = true
        }

        // Update session
        session.answerQuestion(correctly: isCorrect)
    }

    private func nextQuestion() {
        if session.isComplete {
            // Record results and show summary
            userProgress.recordQuizResult(
                category: category,
                correct: session.correctAnswers,
                total: session.questions.count
            )
            userProgress.useQuizAttempt()
            showSummary = true
        } else {
            // Move to next question
            withAnimation(.spring()) {
                selectedAnswer = nil
                showResult = false
            }
        }
    }
}

struct AnswerButton: View {
    let answer: String
    let isSelected: Bool
    let isCorrect: Bool?
    let isWrong: Bool
    let onTap: () -> Void

    var backgroundColor: Color {
        if let correct = isCorrect {
            if correct && (isSelected || answer == answer) {
                return .geoGreen
            }
        }
        if isWrong {
            return .red
        }
        if isSelected {
            return .geoBlue
        }
        return .geoSecondaryBackground
    }

    var textColor: Color {
        if isCorrect == true || isWrong || isSelected {
            return .white
        }
        return .primary
    }

    var body: some View {
        Button(action: onTap) {
            HStack {
                Text(answer)
                    .font(.body.weight(.medium))
                    .foregroundColor(textColor)

                Spacer()

                if isCorrect == true {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.white)
                } else if isWrong {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backgroundColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected && isCorrect == nil ? Color.geoBlue : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
        .animation(.spring(), value: isCorrect)
    }
}

struct QuizResultView: View {
    @EnvironmentObject var userProgress: UserProgress
    @Environment(\.dismiss) private var dismiss

    let session: QuizSession
    @State private var animateScore = false

    var grade: String {
        let accuracy = session.accuracy
        switch accuracy {
        case 90...100: return "Excellent!"
        case 70..<90: return "Great job!"
        case 50..<70: return "Good effort!"
        default: return "Keep practicing!"
        }
    }

    var gradeColor: Color {
        let accuracy = session.accuracy
        switch accuracy {
        case 90...100: return .geoGreen
        case 70..<90: return .geoBlue
        case 50..<70: return .geoYellow
        default: return .geoOrange
        }
    }

    var body: some View {
        VStack(spacing: 24) {
            // Close button
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.secondary)
                        .padding(10)
                        .background(Color.geoSecondaryBackground)
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal)

            Spacer()

            // Trophy/result icon
            ZStack {
                Circle()
                    .fill(gradeColor.opacity(0.2))
                    .frame(width: 120, height: 120)
                    .scaleEffect(animateScore ? 1 : 0.5)

                Image(systemName: session.accuracy >= 70 ? "trophy.fill" : "star.fill")
                    .font(.system(size: 56))
                    .foregroundColor(gradeColor)
                    .scaleEffect(animateScore ? 1 : 0.5)
            }
            .animation(.spring(response: 0.5, dampingFraction: 0.7), value: animateScore)

            // Grade text
            Text(grade)
                .font(.largeTitle.bold())
                .foregroundColor(.geoNavy)

            // Score
            VStack(spacing: 8) {
                Text("\(session.correctAnswers)/\(session.questions.count)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(gradeColor)

                Text("Correct Answers")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            // Stats row
            HStack(spacing: 32) {
                ResultStat(icon: "percent", value: session.accuracy.formattedPercentage, label: "Accuracy")
                ResultStat(icon: "flame.fill", value: "\(userProgress.currentStreak)", label: "Streak")
            }
            .padding(.top, 16)

            Spacer()

            // Action buttons
            VStack(spacing: 12) {
                Button(action: { dismiss() }) {
                    Text("Continue")
                        .geoPrimaryButton()
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation {
                    animateScore = true
                }
            }
        }
    }
}

struct ResultStat: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.geoBlue)

            Text(value)
                .font(.title2.bold())
                .foregroundColor(.geoNavy)

            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    QuizView(category: .capitals)
        .environmentObject(UserProgress())
}
