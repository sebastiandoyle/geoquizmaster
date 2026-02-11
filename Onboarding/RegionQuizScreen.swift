import SwiftUI

struct RegionQuizScreen: View {
    @EnvironmentObject var userProgress: UserProgress
    let onContinue: () -> Void
    @State private var selectedRegions: Set<Region> = []
    @State private var showContent = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Header
            VStack(spacing: 12) {
                Image(systemName: "map.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.geoBlue)
                    .opacity(showContent ? 1 : 0)
                    .scaleEffect(showContent ? 1 : 0.5)

                Text("Which regions interest you?")
                    .font(.title2.bold())
                    .foregroundColor(.geoNavy)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)

                Text("Select all that apply — we'll personalize your experience")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .opacity(showContent ? 1 : 0)
            }
            .padding(.horizontal, 24)
            .animation(.easeOut(duration: 0.5), value: showContent)

            // Region options
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(Array(Region.allCases.enumerated()), id: \.element.id) { index, region in
                    RegionButton(
                        region: region,
                        isSelected: selectedRegions.contains(region),
                        onTap: { toggleRegion(region) }
                    )
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 30)
                    .animation(
                        .spring(response: 0.5, dampingFraction: 0.7)
                            .delay(Double(index) * 0.1),
                        value: showContent
                    )
                }

                // "All Regions" option
                AllRegionsButton(
                    isSelected: selectedRegions.count == Region.allCases.count,
                    onTap: selectAllRegions
                )
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 30)
                .animation(
                    .spring(response: 0.5, dampingFraction: 0.7)
                        .delay(0.5),
                    value: showContent
                )
            }
            .padding(.horizontal, 24)

            Spacer()

            // Continue button
            Button(action: {
                userProgress.preferredRegions = selectedRegions.isEmpty ? Set(Region.allCases) : selectedRegions
                onContinue()
            }) {
                Text(selectedRegions.isEmpty ? "Skip" : "Continue")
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

    private func toggleRegion(_ region: Region) {
        withAnimation(.geoSpring) {
            if selectedRegions.contains(region) {
                selectedRegions.remove(region)
            } else {
                selectedRegions.insert(region)
            }
        }
    }

    private func selectAllRegions() {
        withAnimation(.geoSpring) {
            if selectedRegions.count == Region.allCases.count {
                selectedRegions.removeAll()
            } else {
                selectedRegions = Set(Region.allCases)
            }
        }
    }
}

struct RegionButton: View {
    let region: Region
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Image(systemName: region.icon)
                    .font(.system(size: 28))
                    .foregroundColor(isSelected ? .white : region.color)

                Text(region.rawValue)
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(isSelected ? .white : .primary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? region.color : Color.geoSecondaryBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? region.color : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
    }
}

struct AllRegionsButton: View {
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Image(systemName: "globe")
                    .font(.system(size: 28))
                    .foregroundColor(isSelected ? .white : .geoBlue)

                Text("All Regions")
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(isSelected ? .white : .primary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? Color.geoBlue : Color.geoSecondaryBackground)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    RegionQuizScreen(onContinue: {})
        .environmentObject(UserProgress())
}
