import SwiftUI

struct DemoQuizScreen: View {
    let onContinue: () -> Void
    @State private var showContent = false
    @State private var selectedAnswer: String?
    @State private var showResult = false
    @State private var isCorrect = false

    private let question = GeographyData.getEasyDemoQuestion()

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            if !showResult {
                // Question view
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 12) {
                        Image(systemName: "lightbulb.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.geoYellow)
                            .opacity(showContent ? 1 : 0)
                            .scaleEffect(showContent ? 1 : 0.5)

                        Text("Quick Quiz!")
                            .font(.title2.bold())
                            .foregroundColor(.geoNavy)
                            .opacity(showContent ? 1 : 0)

                        Text("Let's see what you already know")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .opacity(showContent ? 1 : 0)
                    }
                    .animation(.easeOut(duration: 0.5), value: showContent)

                    // Question
                    Text(question.questionText)
                        .font(.title3.weight(.semibold))
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                        .opacity(showContent ? 1 : 0)
                        .animation(.easeOut(duration: 0.5).delay(0.2), value: showContent)

                    // Answer options
                    VStack(spacing: 12) {
                        ForEach(Array(question.allAnswers.enumerated()), id: \.element) { index, answer in
                            DemoAnswerButton(
                                answer: answer,
                                isSelected: selectedAnswer == answer,
                                onTap: { checkAnswer(answer) }
                            )
                            .opacity(showContent ? 1 : 0)
                            .offset(y: showContent ? 0 : 30)
                            .animation(
                                .spring(response: 0.5, dampingFraction: 0.7)
                                    .delay(Double(index) * 0.1 + 0.3),
                                value: showContent
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                }
            } else {
                // Result view
                VStack(spacing: 24) {
                    // Result icon
                    ZStack {
                        Circle()
                            .fill(isCorrect ? Color.geoGreen.opacity(0.2) : Color.geoOrange.opacity(0.2))
                            .frame(width: 120, height: 120)

                        Image(systemName: isCorrect ? "checkmark.circle.fill" : "lightbulb.fill")
                            .font(.system(size: 60))
                            .foregroundColor(isCorrect ? .geoGreen : .geoOrange)
                    }
                    .scaleEffect(showResult ? 1 : 0.5)
                    .animation(.spring(response: 0.5, dampingFraction: 0.7), value: showResult)

                    VStack(spacing: 8) {
                        Text(isCorrect ? "Nice! You're a natural!" : "Great start!")
                            .font(.title2.bold())
                            .foregroundColor(.geoNavy)

                        Text(isCorrect
                            ? "You clearly know your capitals. Let's build on that!"
                            : "The capital of France is Paris. You'll learn this and more!")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }

                    // Stats preview
                    HStack(spacing: 24) {
                        StatPreview(icon: "globe.americas.fill", value: "195", label: "Countries")
                        StatPreview(icon: "flag.fill", value: "195", label: "Flags")
                        StatPreview(icon: "building.columns.fill", value: "195", label: "Capitals")
                    }
                    .padding(.top, 16)
                }
            }

            Spacer()

            // Continue button (only show after result)
            if showResult {
                Button(action: onContinue) {
                    Text("Continue")
                        .geoPrimaryButton()
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 48)
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .onAppear {
            withAnimation {
                showContent = true
            }
        }
    }

    private func checkAnswer(_ answer: String) {
        selectedAnswer = answer
        isCorrect = answer == question.correctAnswer

        // Delay showing result for dramatic effect
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                showResult = true
            }
        }
    }
}

struct DemoAnswerButton: View {
    let answer: String
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack {
                Text(answer)
                    .font(.body.weight(.medium))
                    .foregroundColor(isSelected ? .white : .primary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.geoBlue : Color.geoSecondaryBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.geoBlue : Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .disabled(isSelected)
    }
}

struct StatPreview: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.geoBlue)

            Text(value)
                .font(.headline)
                .foregroundColor(.geoNavy)

            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    DemoQuizScreen(onContinue: {})
}
