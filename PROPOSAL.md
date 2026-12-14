# Project 1 Proposal: Workout Log

I am creating a Workout Log app. When a user first runs the app, they fill out a profile form with their first name, last name, age, weight, weekly workout goal, start date and a theme color (firstName, lastName, age, weight, weeklyWorkoutGoal, startDate, themeColor).

## Screen 1: Profile Form

- Inputs: First name (TextField), Last name (TextField), Age (Stepper), Weight (Slider), Workouts per week (Stepper), Start date (DatePicker), Theme color (ColorPicker).
- The **Start Logging** button stays disabled until the first and last name are filled in.
- Tapping Start Logging saves the form into a `UserProfile` variable and goes to the Home screen, passing that profile along.

## Screen 2: Home

- The user's first name is shown in the top-left title ("Hi, Alex").
- A weekly progress card shows workouts done this week out of the weekly goal, with a progress bar and a percentage. The bar uses the user's theme color while under the goal and turns green when the goal is reached.
- A day header shows the selected day and the total minutes worked out that day.
- Under that is a list of the day's workouts, each showing its name, type, intensity, duration and time.
- An **Add Workout** button opens the Add Workout screen.
- **Gestures:**
  - **Swipe left** goes back one day and shows that day's workouts and totals. **Swipe right** goes forward, up to today. Arrow buttons do the same.
  - **Long press** a workout to delete it, after a confirmation alert.

## Screen 3: Add Workout

- Inputs: Workout name (TextField), Type (Picker: Strength, Cardio, Flexibility, Sports), Duration (Stepper), Intensity 1-10 (Slider), Date and time (DatePicker), Personal record (Toggle), Notes (TextField).
- Save is disabled until a name is entered.
- Tapping **Save** builds a `Workout`, passes it back to the Home screen and returns there. The user then sees the new workout in the list and the updated weekly progress.

## Data Model

```
UserProfile: { firstName, lastName, age, weight, weeklyWorkoutGoal, startDate, themeColor }
Workout:     { id, name, type, durationMinutes, intensity, date, isPersonalRecord, notes }
WorkoutType: enum { strength, cardio, flexibility, sports }
```

## Data Passed Between Screens

- Profile Form → Home: the `UserProfile`.
- Home → Add Workout: the selected day (as the default date) and the theme color.
- Add Workout → Home: the new `Workout`, through an `onSave` callback.
