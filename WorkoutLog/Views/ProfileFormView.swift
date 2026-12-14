import SwiftUI

struct ProfileFormView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var age = 20
    @State private var weight = 150.0
    @State private var weeklyWorkoutGoal = 3
    @State private var startDate = Date.now
    @State private var themeColor = Color.blue

    @State private var profile: UserProfile?
    @State private var showingHome = false

    private var isFormComplete: Bool {
        !firstName.trimmingCharacters(in: .whitespaces).isEmpty
            && !lastName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("About You") {
                    TextField("First name", text: $firstName)
                        .textContentType(.givenName)
                        .accessibilityIdentifier("firstNameField")
                    TextField("Last name", text: $lastName)
                        .textContentType(.familyName)
                        .accessibilityIdentifier("lastNameField")
                    Stepper("Age: \(age)", value: $age, in: 13...100)
                    VStack(alignment: .leading) {
                        Text("Weight: \(Int(weight)) lbs")
                        Slider(value: $weight, in: 80...350, step: 1)
                    }
                }

                Section("Your Goals") {
                    Stepper("Workouts per week: \(weeklyWorkoutGoal)", value: $weeklyWorkoutGoal, in: 1...14)
                    DatePicker("Start date", selection: $startDate, displayedComponents: .date)
                    ColorPicker("Theme color", selection: $themeColor, supportsOpacity: false)
                }

                Section {
                    Button("Start Logging", action: submit)
                        .frame(maxWidth: .infinity)
                        .disabled(!isFormComplete)
                        .accessibilityIdentifier("startLoggingButton")
                } footer: {
                    if !isFormComplete {
                        Text("Enter your first and last name to continue.")
                    }
                }
            }
            .navigationTitle("Workout Log")
            .navigationDestination(isPresented: $showingHome) {
                if let profile {
                    HomeView(profile: profile)
                }
            }
        }
    }

    private func submit() {
        profile = UserProfile(
            firstName: firstName.trimmingCharacters(in: .whitespaces),
            lastName: lastName.trimmingCharacters(in: .whitespaces),
            age: age,
            weight: weight,
            weeklyWorkoutGoal: weeklyWorkoutGoal,
            startDate: startDate,
            themeColor: themeColor
        )
        showingHome = true
    }
}

#Preview {
    ProfileFormView()
}
