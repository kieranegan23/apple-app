import SwiftUI

struct WorkoutRowView: View {
    let workout: Workout
    let accentColor: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: workout.type.systemImage)
                .font(.title2)
                .foregroundStyle(accentColor)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(workout.name)
                        .font(.headline)
                    if workout.isPersonalRecord {
                        Image(systemName: "trophy.fill")
                            .foregroundStyle(.yellow)
                    }
                }
                Text("\(workout.type.rawValue) · \(workout.intensityLabel)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if !workout.notes.isEmpty {
                    Text(workout.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("\(workout.durationMinutes) min")
                    .font(.headline)
                Text(workout.date, style: .time)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    WorkoutRowView(
        workout: Workout(
            name: "Leg Day",
            type: .strength,
            durationMinutes: 45,
            intensity: 8,
            date: .now,
            isPersonalRecord: true,
            notes: "Squat 225 x 5"
        ),
        accentColor: .blue
    )
    .padding()
}
