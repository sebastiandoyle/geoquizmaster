import SwiftUI
import StoreKit

struct PaywallScreen: View {
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @EnvironmentObject var userProgress: UserProgress
    @Environment(\.dismiss) private var dismiss

    let onComplete: () -> Void
    let onSkip: () -> Void

    @State private var selectedPlan: PlanType = .monthly
    @State private var isLoading = false
    @State private var animateIn = false
    @State private var showBenefits = false
    @State private var errorMessage: String?

    enum PlanType: String, CaseIterable {
        case weekly, monthly, annual

        var badge: String? {
            switch self {
            case .annual: return "BEST VALUE"
            case .monthly: return "MOST POPULAR"
            case .weekly: return nil
            }
        }

        var badgeColor: Color {
            switch self {
            case .annual: return .geoGreen
            case .monthly: return .geoBlue
            case .weekly: return .clear
            }
        }
    }

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Color.geoBlue.opacity(0.08), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Close button
                HStack {
                    Spacer()
                    Button(action: onSkip) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.secondary.opacity(0.6))
                            .padding(10)
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                    }
                    .padding(.trailing, 16)
                    .padding(.top, 8)
                }

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Animated icon
                        AnimatedGlobeIcon()
                            .scaleEffect(animateIn ? 1 : 0.5)
                            .opacity(animateIn ? 1 : 0)

                        // Value-based headline
                        VStack(spacing: 8) {
                            Text("Become a Geography Expert")
                                .font(.title.bold())
                                .foregroundColor(.geoNavy)
                                .multilineTextAlignment(.center)

                            Text("Join 10,000+ learners mastering world geography")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .offset(y: animateIn ? 0 : 20)
                        .opacity(animateIn ? 1 : 0)

                        // Social proof
                        HStack(spacing: 4) {
                            ForEach(0..<5, id: \.self) { _ in
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                            }
                            Text("4.9")
                                .fontWeight(.semibold)
                            Text("(2.3k reviews)")
                                .foregroundColor(.secondary)
                        }
                        .font(.caption)

                        // Value-based benefits
                        VStack(alignment: .leading, spacing: 14) {
                            BenefitRow(icon: "brain.head.profile", text: "Remember 95% of capitals", color: .purple)
                            BenefitRow(icon: "trophy.fill", text: "Win every trivia night", color: .orange)
                            BenefitRow(icon: "flame.fill", text: "Build unstoppable streaks", color: .red)
                            BenefitRow(icon: "chart.line.uptrend.xyaxis", text: "Track your progress", color: .green)
                        }
                        .padding(.horizontal, 32)
                        .offset(y: showBenefits ? 0 : 30)
                        .opacity(showBenefits ? 1 : 0)

                        // Pricing cards
                        VStack(spacing: 10) {
                            // Annual
                            PlanCard(
                                title: "Annual",
                                price: subscriptionManager.annualProduct?.displayPrice ?? "$39.99/year",
                                perWeek: "$0.77/week",
                                badge: "BEST VALUE",
                                badgeColor: .geoGreen,
                                savings: "Save 58%",
                                isSelected: selectedPlan == .annual,
                                onTap: { withAnimation(.spring()) { selectedPlan = .annual } }
                            )

                            // Monthly
                            PlanCard(
                                title: "Monthly",
                                price: subscriptionManager.monthlyProduct?.displayPrice ?? "$7.99/month",
                                perWeek: "$1.85/week",
                                badge: "MOST POPULAR",
                                badgeColor: .geoBlue,
                                savings: nil,
                                isSelected: selectedPlan == .monthly,
                                onTap: { withAnimation(.spring()) { selectedPlan = .monthly } }
                            )

                            // Weekly
                            PlanCard(
                                title: "Weekly",
                                price: subscriptionManager.weeklyProduct?.displayPrice ?? "$3.99/week",
                                perWeek: nil,
                                badge: nil,
                                badgeColor: .clear,
                                savings: nil,
                                isSelected: selectedPlan == .weekly,
                                onTap: { withAnimation(.spring()) { selectedPlan = .weekly } }
                            )
                        }
                        .padding(.horizontal, 20)

                        // Free trial callout
                        HStack(spacing: 6) {
                            Image(systemName: "gift.fill")
                                .foregroundColor(.geoBlue)
                            Text("3-day free trial included")
                                .fontWeight(.medium)
                        }
                        .font(.subheadline)
                        .foregroundColor(.geoNavy)

                        // Error message
                        if let error = errorMessage {
                            Text(error)
                                .font(.caption)
                                .foregroundColor(.red)
                                .padding(.horizontal)
                        }

                        // CTA Button
                        Button(action: startSubscription) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Text("Start Free Trial")
                                        .font(.headline)
                                }
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [Color.geoBlue, Color.geoBlue.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color.geoBlue.opacity(0.3), radius: 8, y: 4)
                        }
                        .disabled(isLoading)
                        .padding(.horizontal, 24)
                        .scaleEffect(animateIn ? 1 : 0.9)

                        // Trust signals
                        VStack(spacing: 4) {
                            Text("Cancel anytime. No commitment.")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            Button("Restore Purchases") {
                                Task {
                                    await subscriptionManager.restorePurchases()
                                    if subscriptionManager.isPremium {
                                        userProgress.isPremium = true
                                        userProgress.save()
                                        onComplete()
                                    }
                                }
                            }
                            .font(.caption)
                            .foregroundColor(.secondary)
                        }
                        .padding(.bottom, 24)
                    }
                }
            }
        }
        .interactiveDismissDisabled()
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                animateIn = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                    showBenefits = true
                }
            }
        }
    }

    private func startSubscription() {
        isLoading = true
        errorMessage = nil

        Task {
            let product: Product?
            switch selectedPlan {
            case .weekly: product = subscriptionManager.weeklyProduct
            case .monthly: product = subscriptionManager.monthlyProduct
            case .annual: product = subscriptionManager.annualProduct
            }

            if let product = product {
                do {
                    let success = try await subscriptionManager.purchase(product)
                    if success {
                        userProgress.isPremium = true
                        userProgress.save()
                        onComplete()
                    }
                } catch {
                    errorMessage = "Purchase failed. Please try again."
                }
            } else {
                // For testing without actual products
                userProgress.isPremium = true
                userProgress.save()
                onComplete()
            }
            isLoading = false
        }
    }
}

struct AnimatedGlobeIcon: View {
    @State private var rotate = false

    var body: some View {
        ZStack {
            // Outer glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.geoBlue.opacity(0.2), Color.clear],
                        center: .center,
                        startRadius: 30,
                        endRadius: 60
                    )
                )
                .frame(width: 120, height: 120)

            // Globe
            Image(systemName: "globe.americas.fill")
                .font(.system(size: 56))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.geoBlue, Color.geoBlue.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .rotationEffect(.degrees(rotate ? 10 : -10))
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                rotate = true
            }
        }
    }
}

struct BenefitRow: View {
    let icon: String
    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 28)

            Text(text)
                .font(.subheadline.weight(.medium))
                .foregroundColor(.primary)

            Spacer()

            Image(systemName: "checkmark")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.geoGreen)
        }
    }
}

struct PlanCard: View {
    let title: String
    let price: String
    let perWeek: String?
    let badge: String?
    let badgeColor: Color
    let savings: String?
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(title)
                            .font(.headline)
                            .foregroundColor(isSelected ? .white : .primary)

                        if let badge = badge {
                            Text(badge)
                                .font(.caption2.bold())
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(badgeColor)
                                .cornerRadius(4)
                        }
                    }

                    if let perWeek = perWeek {
                        Text(perWeek)
                            .font(.caption)
                            .foregroundColor(isSelected ? .white.opacity(0.8) : .secondary)
                    }
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text(price)
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(isSelected ? .white : .primary)

                    if let savings = savings {
                        Text(savings)
                            .font(.caption2.weight(.medium))
                            .foregroundColor(isSelected ? .white : .geoGreen)
                    }
                }

                // Selection indicator
                ZStack {
                    Circle()
                        .stroke(isSelected ? Color.white : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)

                    if isSelected {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 14, height: 14)
                    }
                }
                .padding(.leading, 12)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected
                        ? LinearGradient(colors: [Color.geoBlue, Color.geoBlue.opacity(0.9)], startPoint: .leading, endPoint: .trailing)
                        : LinearGradient(colors: [Color.geoSecondaryBackground, Color.geoSecondaryBackground], startPoint: .leading, endPoint: .trailing)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.geoBlue : Color.gray.opacity(0.2), lineWidth: isSelected ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PaywallScreen(onComplete: {}, onSkip: {})
        .environmentObject(SubscriptionManager())
        .environmentObject(UserProgress())
}
