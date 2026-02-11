import SwiftUI

struct GoalQuizScreen: View {
    @EnvironmentObject var userProgress: UserProgress
    let onContinue: () -> Void
    @State private var selectedGoal: LearningGoal?
    @State private var showContent = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Header
            VStack(spacing: 12) {
                Image(systemName: "target")
                    .font(.system(size: 48))
                    .foregroundColor(.geoBlue)
                    .opacity(showContent ? 1 : 0)
                    .scaleEffect(showContent ? 1 : 0.5)

                Text("What's your geography goal?")
                    .font(.title2.bold())
                    .foregroundColor(.geoNavy)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)

                Text("This helps us tailor your learning journey")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)
            }
            .padding(.horizontal, 24)
            .animation(.easeOut(duration: 0.5), value: showContent)

            // Goal options
            VStack(spacing: 12) {
                ForEach(Array(LearningGoal.allCases.enumerated()), id: \.element.id) { index, goal in
                    GoalButton(
                        goal: goal,
                        isSelected: selectedGoal == goal,
                        onTap: { selectGoal(goal) }
                    )
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 30)
                    .animation(
                        .spring(response: 0.5, dampingFraction: 0.7)
                            .delay(Double(index) * 0.1),
                        value: showContent
                    )
                }
            }
            .padding(.horizontal, 24)

            Spacer()

            // Continue button
            Button(action: {
                if let goal = selectedGoal {
                    userProgress.learningGoal = goal
                }
                onContinue()
            }) {
                Text(selectedGoal == nil ? "Skip" : "Continue")
                    .geoPrimaryButton()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 48)
            .opacity(showContent ? 1 : 0)
            .animation(.easeOut(duration: 0.5).delay(0.6), value: showContent)
        }
        .onAppear {
            withAnimation {
                showContent = true
            }
        }
    }

    private func selectGoal(_ goal: LearningGoal) {
        withAnimation(.geoSpring) {
            selectedGoal = goal
        }
    }
}

struct GoalButton: View {
    let goal: LearningGoal
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                Image(systemName: goal.icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .white : .geoBlue)
                    .frame(width: 40)

                Text(goal.rawValue)
                    .font(.body.weight(.medium))
                    .foregroundColor(isSelected ? .white : .primary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? Color.geoBlue : Color.geoSecondaryBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? Color.geoBlue : Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    GoalQuizScreen(onContinue: {})
        .environmentObject(UserProgress())
}
