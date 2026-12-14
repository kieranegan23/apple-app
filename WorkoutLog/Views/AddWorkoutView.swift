import SwiftUI

struct AddWorkoutView: View {
    let accentColor: Color
    let onSave: (Workout) -> Void

    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var type = WorkoutType.strength
    @State private var durationMinutes = 30
    @State private var intensity = 5.0
    @State private var date: Date
    @State private var isPersonalRecord = false
    @State private var notes = ""

    init(defaultDate: Date, accentColor: Color, onSave: @escaping (Workout) -> Void) {
        _date = State(initialValue: defaultDate)
        self.accentColor = accentColor
        self.onSave = onSave
    }

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        Form {
            Section("Workout") {
                TextField("Name (e.g. Leg Day)", text: $name)
                    .accessibilityIdentifier("workoutNameField")
                Picker("Type", selection: $type) {
                    ForEach(WorkoutType.allCases) { workoutType in
                        Label(workoutType.rawValue, systemImage: workoutType.systemImage)
                            .tag(workoutType)
                    }
                }
                Stepper("Duration: \(durationMinutes) min", value: $durationMinutes, in: 5...300, step: 5)
                VStack(alignment: .leading) {
                    Text("Intensity: \(Int(intensity))/10 (\(Workout.intensityLabel(for: intensity)))")
                    Slider(value: $intensity, in: 1...10, step: 1)
                }
            }

            Section("Details") {
                DatePicker("When", selection: $date, in: ...Date.now, displayedComponents: [.date, .hourAndMinute])
                Toggle("Personal record", isOn: $isPersonalRecord)
                TextField("Notes", text: $notes, axis: .vertical)
                    .lineLimit(3...6)
            }
        }
        .tint(accentColor)
        .navigationTitle("Add Workout")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save", action: save)
                    .disabled(!canSave)
                    .accessibilityIdentifier("saveWorkoutButton")
            }
        }
    }

    private func save() {
        let workout = Workout(
            name: name.trimmingCharacters(in: .whitespaces),
            type: type,
            durationMinutes: durationMinutes,
            intensity: intensity,
            date: date,
            isPersonalRecord: isPersonalRecord,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        onSave(workout)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        AddWorkoutView(defaultDate: .now, accentColor: .blue) { _ in }
    }
}
