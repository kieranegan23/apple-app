import XCTest

final class WorkoutLogUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testFullAppFlow() throws {
        let app = XCUIApplication()
        app.launch()

        // Screen 1: profile form
        let startButton = app.buttons["startLoggingButton"]
        XCTAssertTrue(startButton.waitForExistence(timeout: 10), "Profile form did not appear")
        XCTAssertFalse(startButton.isEnabled, "Start Logging should be disabled until names are entered")

        let firstNameField = app.textFields["firstNameField"]
        firstNameField.tap()
        firstNameField.typeText("Alex")
        let lastNameField = app.textFields["lastNameField"]
        lastNameField.tap()
        lastNameField.typeText("Smith\n")

        XCTAssertTrue(startButton.isEnabled, "Start Logging should be enabled once names are entered")
        saveScreenshot(of: app, named: "1-Profile-Form")
        startButton.tap()

        // Screen 2: home, with the profile passed in
        XCTAssertTrue(app.navigationBars["Hi, Alex"].waitForExistence(timeout: 5), "Home did not show the first name")
        XCTAssertTrue(app.staticTexts["0 of 3 workouts"].exists, "Weekly goal from the form was not passed to Home")
        saveScreenshot(of: app, named: "2-Home-Empty")

        app.buttons["addWorkoutButton"].tap()

        // Screen 3: add workout
        let workoutNameField = app.textFields["workoutNameField"]
        XCTAssertTrue(workoutNameField.waitForExistence(timeout: 5), "Add Workout screen did not appear")
        workoutNameField.tap()
        workoutNameField.typeText("Leg Day\n")
        saveScreenshot(of: app, named: "3-Add-Workout")
        app.buttons["saveWorkoutButton"].tap()

        // Back on home: the new workout was passed back
        let workoutRow = app.staticTexts["Leg Day"]
        XCTAssertTrue(workoutRow.waitForExistence(timeout: 5), "Saved workout is not in the Home list")
        XCTAssertTrue(app.staticTexts["1 of 3 workouts"].exists, "Weekly progress did not update")
        saveScreenshot(of: app, named: "4-Home-With-Workout")

        // Swipe gesture: left goes to yesterday, right comes back
        let progressCardTitle = app.staticTexts["This Week"]
        progressCardTitle.swipeLeft()
        XCTAssertTrue(app.staticTexts["Yesterday"].waitForExistence(timeout: 5), "Swipe left did not go to yesterday")
        XCTAssertFalse(workoutRow.exists, "Today's workout should not show on yesterday")
        saveScreenshot(of: app, named: "5-Swiped-To-Yesterday")

        progressCardTitle.swipeRight()
        XCTAssertTrue(app.staticTexts["Today"].waitForExistence(timeout: 5), "Swipe right did not return to today")
        XCTAssertTrue(workoutRow.waitForExistence(timeout: 5))

        // Long press gesture: delete the workout
        workoutRow.press(forDuration: 1.2)
        let deleteButton = app.alerts.buttons["Delete"]
        XCTAssertTrue(deleteButton.waitForExistence(timeout: 5), "Long press did not show the delete alert")
        saveScreenshot(of: app, named: "6-Delete-Alert")
        deleteButton.tap()

        expectation(for: NSPredicate(format: "exists == false"), evaluatedWith: workoutRow)
        waitForExpectations(timeout: 5)
        saveScreenshot(of: app, named: "7-Workout-Deleted")
    }

    @MainActor
    private func saveScreenshot(of app: XCUIApplication, named name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
