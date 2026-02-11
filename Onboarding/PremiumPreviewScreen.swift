import SwiftUI

struct PremiumPreviewScreen: View {
    let onContinue: () -> Void
    @State private var showContent = false
    @State private var animateCategories = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Header
            VStack(spacing: 12) {
                Image(systemName: "sparkles")
                    .font(.system(size: 48))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.geoYellow, Color.geoOrange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .opacity(showContent ? 1 : 0)
                    .scaleEffect(showContent ? 1 : 0.5)

                Text("You're ready to explore the world!")
                    .font(.title2.bold())
                    .foregroundColor(.geoNavy)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)

                Text("Unlock all 5 categories and unlimited quizzes")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)
            }
            .padding(.horizontal, 24)
            .animation(.easeOut(duration: 0.5), value: showContent)

            // Categories preview
            VStack(spacing: 12) {
                ForEach(Array(QuizCategory.allCases.enumerated()), id: \.element.id) { index, category in
                    CategoryPreviewRow(
                        category: category,
                        isUnlocked: !category.isPremium
                    )
                    .opacity(animateCategories ? 1 : 0)
                    .offset(x: animateCategories ? 0 : -50)
                    .animation(
                        .spring(response: 0.5, dampingFraction: 0.7)
                            .delay(Double(index) * 0.1),
                        value: animateCategories
                    )
                }
            }
            .padding(.horizontal, 24)

            // Premium benefits
            VStack(spacing: 8) {
                BenefitPreviewRow(icon: "infinity", text: "Unlimited daily quizzes")
                BenefitPreviewRow(icon: "flame.fill", text: "Streak protection")
                BenefitPreviewRow(icon: "chart.bar.fill", text: "Detailed statistics")
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .opacity(showContent ? 1 : 0)
            .animation(.easeOut(duration: 0.5).delay(0.5), value: showContent)

            Spacer()

            // CTA Button
            Button(action: onContinue) {
                HStack {
                    Text("See Plans")
                    Image(systemName: "arrow.right")
                }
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
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation {
                    animateCategories = true
                }
            }
        }
    }
}

struct CategoryPreviewRow: View {
    let category: QuizCategory
    let isUnlocked: Bool

    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Circle()
                    .fill(category.color.opacity(0.2))
                    .frame(width: 44, height: 44)

                Image(systemName: category.icon)
                    .font(.system(size: 20))
                    .foregroundColor(category.color)
            }

            // Text
            VStack(alignment: .leading, spacing: 2) {
                Text(category.rawValue)
                    .font(.headline)
                    .foregroundColor(.primary)

                Text(category.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            // Lock/Checkmark
            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.geoGreen)
            } else {
                HStack(spacing: 4) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 12))
                    Text("PRO")
                        .font(.caption.bold())
                }
                .foregroundColor(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(
                    LinearGradient(
                        colors: [Color.geoOrange, Color.geoOrange.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
            }
        }
        .padding(12)
        .background(Color.geoSecondaryBackground)
        .cornerRadius(12)
    }
}

struct BenefitPreviewRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(.geoBlue)
                .frame(width: 24)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.primary)

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    PremiumPreviewScreen(onContinue: {})
}
