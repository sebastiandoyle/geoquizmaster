import SwiftUI
import UIKit

// MARK: - Color Extensions

extension Color {
    static let geoBlue = Color(red: 26/255, green: 115/255, blue: 232/255)
    static let geoNavy = Color(red: 25/255, green: 55/255, blue: 109/255)
    static let geoGreen = Color(red: 52/255, green: 168/255, blue: 83/255)
    static let geoYellow = Color(red: 251/255, green: 188/255, blue: 4/255)
    static let geoOrange = Color(red: 255/255, green: 112/255, blue: 67/255)
    static let geoPurple = Color(red: 156/255, green: 39/255, blue: 176/255)

    static let geoBackground = Color(UIColor.systemBackground)
    static let geoSecondaryBackground = Color(UIColor.secondarySystemBackground)
}

// MARK: - View Extensions

extension View {
    func geoCard() -> some View {
        self
            .background(Color.geoSecondaryBackground)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }

    func geoPrimaryButton() -> some View {
        self
            .font(.headline)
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

    func geoSecondaryButton() -> some View {
        self
            .font(.headline)
            .foregroundColor(.geoBlue)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.geoBlue.opacity(0.1))
            .cornerRadius(14)
    }
}

// MARK: - Animation Extensions

extension Animation {
    static let geoSpring = Animation.spring(response: 0.5, dampingFraction: 0.7)
    static let geoEaseOut = Animation.easeOut(duration: 0.3)
}

// MARK: - Number Formatting

extension Int {
    var formattedWithCommas: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }
}

extension Double {
    var formattedPercentage: String {
        String(format: "%.1f%%", self)
    }
}
