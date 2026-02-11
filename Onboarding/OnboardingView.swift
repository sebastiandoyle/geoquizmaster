import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var subscriptionManager: SubscriptionManager
    @State private var currentPage = 0
    @State private var showPaywall = false

    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [Color.geoBlue.opacity(0.1), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress indicator
                HStack(spacing: 8) {
                    ForEach(0..<5) { index in
                        Capsule()
                            .fill(index <= currentPage ? Color.geoBlue : Color.gray.opacity(0.3))
                            .frame(height: 4)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

                TabView(selection: $currentPage) {
                    WelcomeScreen(onContinue: nextPage)
                        .tag(0)

                    RegionQuizScreen(onContinue: nextPage)
                        .tag(1)

                    GoalQuizScreen(onContinue: nextPage)
                        .tag(2)

                    DemoQuizScreen(onContinue: nextPage)
                        .tag(3)

                    PremiumPreviewScreen(onContinue: { showPaywall = true })
                        .tag(4)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.geoSpring, value: currentPage)
            }
        }
        .sheet(isPresented: $showPaywall) {
            PaywallScreen(
                onComplete: completeOnboarding,
                onSkip: completeOnboarding
            )
        }
    }

    private func nextPage() {
        withAnimation(.geoSpring) {
            currentPage += 1
        }
    }

    private func completeOnboarding() {
        userProgress.hasCompletedOnboarding = true
        userProgress.isPremium = subscriptionManager.isPremium
        userProgress.save()
    }
}

#Preview {
    OnboardingView()
        .environmentObject(UserProgress())
        .environmentObject(SubscriptionManager())
}
