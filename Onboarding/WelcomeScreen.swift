import SwiftUI

struct WelcomeScreen: View {
    let onContinue: () -> Void
    @State private var animateGlobe = false
    @State private var showContent = false

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Animated globe
            ZStack {
                // Outer glow
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.geoBlue.opacity(0.3), Color.clear],
                            center: .center,
                            startRadius: 80,
                            endRadius: 160
                        )
                    )
                    .frame(width: 300, height: 300)
                    .scaleEffect(animateGlobe ? 1.1 : 1.0)

                // Globe
                Image(systemName: "globe.americas.fill")
                    .font(.system(size: 120))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.geoBlue, Color.geoBlue.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .rotationEffect(.degrees(animateGlobe ? 5 : -5))

                // Floating pins
                ForEach(0..<4) { index in
                    Image(systemName: "mappin.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.geoOrange)
                        .offset(
                            x: CGFloat([-60, 70, -40, 50][index]),
                            y: CGFloat([-50, -30, 60, 40][index])
                        )
                        .opacity(showContent ? 1 : 0)
                        .scaleEffect(showContent ? 1 : 0.5)
                        .animation(
                            .spring(response: 0.6, dampingFraction: 0.7)
                                .delay(Double(index) * 0.15 + 0.5),
                            value: showContent
                        )
                }
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                    animateGlobe = true
                }
                withAnimation(.easeOut(duration: 0.5)) {
                    showContent = true
                }
            }

            // Text content
            VStack(spacing: 12) {
                Text("Master World Geography")
                    .font(.largeTitle.bold())
                    .foregroundColor(.geoNavy)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)

                Text("Capitals, countries, flags and more — learn while having fun")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)
            }
            .animation(.easeOut(duration: 0.5).delay(0.2), value: showContent)

            Spacer()

            // CTA Button
            Button(action: onContinue) {
                Text("Get Started")
                    .geoPrimaryButton()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 48)
            .opacity(showContent ? 1 : 0)
            .animation(.easeOut(duration: 0.5).delay(0.4), value: showContent)
        }
    }
}

#Preview {
    WelcomeScreen(onContinue: {})
}
