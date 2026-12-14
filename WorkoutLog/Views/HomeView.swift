import SwiftUI

struct HomeView: View {
    let profile: UserProfile

    @State private var workouts: [Workout] = []
    @State private var selectedDate = Date.now
    @State private var showingAddWorkout = false
    @State private var workoutToDelete: Workout?
    @State private var showingDeleteAlert = false

    private let calendar = Calendar.current

    private var workoutsForSelectedDay: [Workout] {
        workouts
            .filter { calendar.isDate($0.date, inSameDayAs: selectedDate) }
            .sorted { $0.date < $1.date }
    }

    private var workoutsThisWeek: Int {
        workouts.filter { calendar.isDate($0.date, equalTo: selectedDate, toGranularity: .weekOfYear) }.count
    }

    private var weeklyProgress: Double {
        min(Double(workoutsThisWeek) / Double(profile.weeklyWorkoutGoal), 1)
    }

    private var isGoalMet: Bool {
        workoutsThisWeek >= profile.weeklyWorkoutGoal
    }

    private var minutesForSelectedDay: Int {
        workoutsForSelectedDay.reduce(0) { $0 + $1.durationMinutes }
    }

    private var isToday: Bool {
        calendar.isDateInToday(selectedDate)
    }

    private var dayTitle: String {
        if isToday {
            return "Today"
        }
        if calendar.isDateInYesterday(selectedDate) {
            return "Yesterday"
        }
        return selectedDate.formatted(date: .abbreviated, time: .omitted)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Training since \(profile.startDate.formatted(date: .long, time: .omitted))")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            weeklyProgressCard
            daySelector
            workoutList
            addWorkoutButton
        }
        .padding()
        .contentShape(Rectangle())
        .simultaneousGesture(daySwipeGesture)
        .navigationTitle("Hi, \(profile.firstName)")
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showingAddWorkout) {
            AddWorkoutView(defaultDate: selectedDate, accentColor: profile.themeColor, onSave: addWorkout)
        }
        .alert("Delete this workout?", isPresented: $showingDeleteAlert, presenting: workoutToDelete) { workout in
            Button("Delete", role: .destructive) { delete(workout) }
            Button("Cancel", role: .cancel) {}
        } message: { workout in
            Text("\(workout.name) will be removed from your log.")
        }
    }

    private var weeklyProgressCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("This Week")
                .font(.headline)
            Text("\(workoutsThisWeek) of \(profile.weeklyWorkoutGoal) workouts")
            ProgressView(value: weeklyProgress)
                .tint(isGoalMet ? .green : profile.themeColor)
            Text(isGoalMet ? "Goal reached!" : "\(Int(weeklyProgress * 100))% of your weekly goal")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(profile.themeColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
    }

    private var daySelector: some View {
        HStack {
            Button {
                changeDay(by: -1)
            } label: {
                Image(systemName: "chevron.left")
            }

            Spacer()

            VStack {
                Text(dayTitle)
                    .font(.headline)
                Text("\(minutesForSelectedDay) min total")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button {
                changeDay(by: 1)
            } label: {
                Image(systemName: "chevron.right")
            }
            .disabled(isToday)
        }
        .font(.title3)
        .tint(profile.themeColor)
    }

    @ViewBuilder
    private var workoutList: some View {
        if workoutsForSelectedDay.isEmpty {
            ContentUnavailableView(
                "No Workouts",
                systemImage: "figure.run",
                description: Text("Tap Add Workout to log one.\nSwipe left to see earlier days.")
            )
            .frame(maxHeight: .infinity)
        } else {
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(workoutsForSelectedDay) { workout in
                        WorkoutRowView(workout: workout, accentColor: profile.themeColor)
                            .onLongPressGesture {
                                workoutToDelete = workout
                                showingDeleteAlert = true
                            }
                    }
                }
            }
            .frame(maxHeight: .infinity)

            Text("Long press a workout to delete it.")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
        }
    }

    private var addWorkoutButton: some View {
        Button {
            showingAddWorkout = true
        } label: {
            Label("Add Workout", systemImage: "plus")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .tint(profile.themeColor)
        .accessibilityIdentifier("addWorkoutButton")
    }

    private var daySwipeGesture: some Gesture {
        DragGesture(minimumDistance: 30)
            .onEnded { value in
                let horizontal = value.translation.width
                // Ignore mostly-vertical drags so scrolling the list doesn't change the day.
                guard abs(horizontal) > abs(value.translation.height) else { return }
                changeDay(by: horizontal < 0 ? -1 : 1)
            }
    }

    private func changeDay(by days: Int) {
        if days > 0 && isToday {
            return
        }
        guard let newDate = calendar.date(byAdding: .day, value: days, to: selectedDate) else { return }
        withAnimation {
            selectedDate = newDate
        }
    }

    private func addWorkout(_ workout: Workout) {
        workouts.append(workout)
        selectedDate = workout.date
    }

    private func delete(_ workout: Workout) {
        workouts.removeAll { $0.id == workout.id }
    }
}

#Preview {
    NavigationStack {
        HomeView(profile: .sample)
    }
}
