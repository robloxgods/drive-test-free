# drive-test-free - Ontario G1 Driving Exam

A free practice app for the Ontario G1 knowledge test, for **iPhone, iPad and Mac**. It's built with SwiftUI and works offline, with no account and no ads.

> **Unofficial study aid.** This app is not connected with DriveTest, ServiceOntario or the Government of Ontario. Always check the [Official MTO Driver's Handbook](https://www.ontario.ca/document/official-mto-drivers-handbook) for the current rules.

## Features

- **290 practice questions**: 197 on the rules of the road and 93 on road signs, each with a short explanation. Questions are original wording, checked against the official handbook.
- **Study**
  - *Practice mode*: random questions that show right away whether your answer is correct.
  - *Review mode*: every question in number order. Tap the eye to show or hide the answer, or tap it twice quickly to keep answers showing.
- **Exam**
  - *Official exam*: 20 rules questions, then 20 sign questions, like the real G1 test. You need 16 correct in each section to pass.
  - *Custom exam*: choose how many rules and sign questions to answer.
  - A timer, a question strip, and "Save for later" to mark questions to come back to.
  - *Locked mode* (on by default) hides the menu and locks most settings during an exam. The red power button ends an exam without grading it.
- **Shuffled answers**: the four choices appear in a new order each time, so you learn the answer rather than its position.
- **Bookmarks and Review bookmarked**: save questions and go over them again.
- **Question log**: your last correct and incorrect answers, which you can filter.
- **Home page**: a button for every part of the app, with a search bar on iPhone and iPad.
- **Settings**, with a search bar on iPhone and iPad
  - Light or dark mode.
  - Text size 1–5 (iPhone and iPad).
  - Color theme: red, orange, yellow, green, blue, purple, white, or your own color.
  - Nine app icons to choose from.
  - Exam options: Locked mode, pass or fail for custom exams, and showing the stopwatch.
  - Accessibility: vibrations (iPhone), and images that expand to full screen, where you can zoom in.
  - Links to our X, Discord and GitHub pages.
  - Report an issue by email.
  - Terms of Service and Privacy Policy.
- Your progress is saved on your device and nowhere else.

## Requirements

| | |
|---|---|
| iPhone and iPad | iOS / iPadOS 17 or later |
| Mac | macOS 14 or later |
| To build | Xcode 16 or later |

## Building

1. Clone the repository:
   ```bash
   git clone https://github.com/robloxgods/drive-test-free.git
   ```
2. Open `DriveTestFree.xcodeproj` in Xcode.
3. Pick the **DriveTestFree** scheme and a destination: **My Mac**, an iPhone or iPad simulator, or a connected device.
4. Press **⌘R**.

To run it on your own iPhone or iPad, open the project's **Signing & Capabilities** tab, choose your team, then press **⌘R** with the device connected. A free Apple account works, but the app has to be reinstalled every 7 days.

## Project layout

```
DriveTestFree/
├── DriveTestFreeApp.swift   App entry point
├── Models/                  Questions, exams and saved progress
├── Views/                   Screens: study, exam, lists, settings
├── Legal/                   Terms of Service and Privacy Policy
├── Assets.xcassets/         App icons and road sign images
└── questions.json           The question bank
questions.html               All questions and signs on one page, for studying in a browser
```

## Question bank format

Questions live in `DriveTestFree/questions.json`. Each one looks like this:

```json
{
  "id": 1,
  "category": "signs",
  "question": "What must you do at this sign?",
  "image": { "name": "sign-stop", "description": "Red eight-sided sign with white letters" },
  "options": [
    { "id": 1, "text": "Come to a complete stop and go only when the way is clear" },
    { "id": 2, "text": "Stop only if other vehicles are waiting" },
    { "id": 3, "text": "Slow down and go if no one is coming" },
    { "id": 4, "text": "Stop only when pedestrians are present" }
  ],
  "correctOptionId": 1,
  "explanation": "Stop fully at the stop line, crosswalk, sidewalk edge or intersection edge, in that order, and wait until the way is clear."
}
```

- `category` is `rules` or `signs`.
- `image` is optional. Its `name` must match an image in `Assets.xcassets/Signs`.
- Never reuse or renumber an `id`, because bookmarks and the log refer to questions by `id`.
- If you change the questions, regenerate `questions.html` so it stays in step.

## Reporting a problem

Spotted a wrong answer or a bug? Tap the red flag on any question, or use **Settings → Report an issue**. You can also email unknownyayuseryay@gmail.com, or open an issue on GitHub.
