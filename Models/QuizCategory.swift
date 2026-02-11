import SwiftUI

enum QuizCategory: String, CaseIterable, Codable, Identifiable {
    case capitals = "Capitals"
    case countries = "Countries"
    case flags = "Flags"
    case borders = "Borders"
    case landmarks = "Landmarks"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .capitals: return "building.columns.fill"
        case .countries: return "globe.americas.fill"
        case .flags: return "flag.fill"
        case .borders: return "map.fill"
        case .landmarks: return "mountain.2.fill"
        }
    }

    var color: Color {
        switch self {
        case .capitals: return .blue
        case .countries: return .green
        case .flags: return .red
        case .borders: return .purple
        case .landmarks: return .orange
        }
    }

    var isPremium: Bool {
        self != .capitals
    }

    var description: String {
        switch self {
        case .capitals: return "Match countries with their capitals"
        case .countries: return "Identify countries by shape"
        case .flags: return "Recognize flags from around the world"
        case .borders: return "Name the bordering countries"
        case .landmarks: return "Match landmarks to their countries"
        }
    }

    var questionCount: Int {
        switch self {
        case .capitals: return 195
        case .countries: return 195
        case .flags: return 195
        case .borders: return 150
        case .landmarks: return 100
        }
    }
}

enum Region: String, CaseIterable, Codable, Identifiable {
    case europe = "Europe"
    case asia = "Asia"
    case americas = "Americas"
    case africa = "Africa"
    case oceania = "Oceania"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .europe: return "building.2.fill"
        case .asia: return "house.lodge.fill"
        case .americas: return "building.columns.fill"
        case .africa: return "pyramid.fill"
        case .oceania: return "leaf.fill"
        }
    }

    var color: Color {
        switch self {
        case .europe: return .blue
        case .asia: return .red
        case .americas: return .green
        case .africa: return .orange
        case .oceania: return .cyan
        }
    }
}

enum LearningGoal: String, Codable, CaseIterable, Identifiable {
    case aceClass = "Ace geography class"
    case triviaWin = "Win at trivia night"
    case travel = "Travel preparation"
    case generalKnowledge = "General knowledge"
    case funChallenge = "Fun challenge"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .aceClass: return "graduationcap.fill"
        case .triviaWin: return "trophy.fill"
        case .travel: return "airplane"
        case .generalKnowledge: return "brain.head.profile"
        case .funChallenge: return "gamecontroller.fill"
        }
    }
}
