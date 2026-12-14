import SwiftUI

struct UserProfile {
    var firstName: String
    var lastName: String
    var age: Int
    var weight: Double
    var weeklyWorkoutGoal: Int
    var startDate: Date
    var themeColor: Color
}

extension UserProfile {
    static let sample = UserProfile(
        firstName: "Alex",
        lastName: "Smith",
        age: 21,
        weight: 165,
        weeklyWorkoutGoal: 4,
        startDate: .now,
        themeColor: .blue
    )
}
