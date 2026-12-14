import Foundation

enum WorkoutType: String, CaseIterable, Identifiable {
    case strength = "Strength"
    case cardio = "Cardio"
    case flexibility = "Flexibility"
    case sports = "Sports"

    var id: Self { self }

    var systemImage: String {
        switch self {
        case .strength: return "dumbbell.fill"
        case .cardio: return "figure.run"
        case .flexibility: return "figure.yoga"
        case .sports: return "sportscourt.fill"
        }
    }
}

struct Workout: Identifiable {
    let id = UUID()
    var name: String
    var type: WorkoutType
    var durationMinutes: Int
    var intensity: Double
    var date: Date
    var isPersonalRecord: Bool
    var notes: String

    var intensityLabel: String {
        Self.intensityLabel(for: intensity)
    }

    static func intensityLabel(for intensity: Double) -> String {
        if intensity < 4 {
            return "Easy"
        }
        if intensity < 7 {
            return "Moderate"
        }
        return "Hard"
    }
}
