# Workout Log (SwiftUI)

Needs a Mac with Xcode 15 or later. The app targets iOS 17.

## Files

```
WorkoutLog/
  WorkoutLogApp.swift        App entry point
  Models/
    UserProfile.swift        Profile form data model
    Workout.swift            Workout model + WorkoutType enum
  Views/
    ProfileFormView.swift    Screen 1: profile form
    HomeView.swift           Screen 2: weekly progress + day's workouts
    AddWorkoutView.swift     Screen 3: add a workout form
    WorkoutRowView.swift     One row in the workout list
```

## Automatic Build on GitHub (No Mac Needed)

Each push to GitHub runs [.github/workflows/ios.yml](.github/workflows/ios.yml) on a GitHub-hosted Mac. It:

1. Generates `WorkoutLog.xcodeproj` from [project.yml](project.yml) with XcodeGen.
2. Builds the app and runs the UI test in [WorkoutLogUITests](WorkoutLogUITests/WorkoutLogUITests.swift) on an iPhone simulator. The test fills in the profile form, adds a workout, swipes to yesterday and back, and long-presses to delete the workout.
3. Saves a screenshot of each step.

To see the result, open the repo's **Actions** tab and click the latest run. A green check means it built and every step worked. To get the screenshots, scroll to the bottom of the run page and download **screenshots** under **Artifacts**.

## Set Up in Xcode

On a Mac with XcodeGen installed (`brew install xcodegen`), run `xcodegen generate` in this folder and open `WorkoutLog.xcodeproj`. Without XcodeGen:

1. Copy this `WorkoutLog` folder to the Mac.
2. In Xcode, choose **File > New > Project > iOS > App**.
   - Product Name: `WorkoutLog`
   - Interface: **SwiftUI**, Language: **Swift**, Storage: **None**
3. In the new project, select the target, open **General**, and set **Minimum Deployments** to iOS 17.0.
4. Delete the generated `ContentView.swift` and `WorkoutLogApp.swift` (choose **Move to Trash**).
5. Drag `WorkoutLogApp.swift` and the `Models` and `Views` folders from this folder into the Xcode project navigator. Tick **Copy items if needed** and the `WorkoutLog` target.
6. Pick an iPhone simulator and press **Run** (Cmd+R).

## Using the Gestures in the Simulator

- **Swipe:** click and drag left or right on the Home screen to change the day.
- **Long press:** click and hold a workout to delete it.
