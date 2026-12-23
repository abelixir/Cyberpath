# CyberPath Phase 0 QA Checklist

Run this checklist in one session on a physical Android device. Record results in `PHASE0_RESULTS_TEMPLATE.md`.

## 0. Environment

- [ ] Flutter version: `flutter --version`
- [ ] Device used: `________________`
- [ ] Phone model: `________________`
- [ ] Android version: `________________`
- [ ] Run `flutter pub get`
- [ ] Run `flutter analyze`
- [ ] Run `flutter test`
- [ ] Run `flutter devices`
- [ ] Run `flutter run`

## 1. Build health

- [ ] Analyze result is 0 errors
- [ ] Tests result passes or any failures are documented
- [ ] App launches on the device
- [ ] No red screen appears on startup

## 2. First-run / Onboarding

- [ ] Cold install app or clear app data
- [ ] Enter a name
- [ ] Choose a career
- [ ] Choose a level
- [ ] Reach Home
- [ ] Kill the app and reopen: onboarding does not repeat

## 3. Home

- [ ] Name is shown
- [ ] Career and level are shown
- [ ] Progress loads
- [ ] Continue Learning opens the topic
- [ ] Stats are visible
- [ ] Pull/refresh does not crash, if refresh is available

## 4. Roadmap

- [ ] Roadmap matches the selected career
- [ ] Stages expand and collapse
- [ ] Topic navigation works
- [ ] Status icons update after progress changes

## 5. Topic details

- [ ] Objectives are visible
- [ ] Activities are visible
- [ ] Resources are visible
- [ ] External resource opens successfully
- [ ] Notes save
- [ ] Reopen the topic: notes are still present
- [ ] Status buttons and quiz entry work

## 6. Quiz

- [ ] Quiz opens for a topic that has a quiz
- [ ] Can answer all questions
- [ ] Submit works
- [ ] A pass marks the topic completed
- [ ] A fail allows retry
- [ ] Quiz flow does not crash

## 7. Schedule

- [ ] Create a study session
- [ ] Complete the study session
- [ ] Delete the study session
- [ ] Empty state is acceptable when no sessions exist
- [ ] Android 13+ notification permission prompt behaves correctly
- [ ] Denied reminder permission does not crash the app

## 8. Profile / Settings

- [ ] Edit name
- [ ] Change career path
- [ ] Switch to Light theme
- [ ] Switch to Dark theme
- [ ] Switch to Blue theme
- [ ] Reset progress shows confirmation
- [ ] After reset, statuses are cleared as intended

## 9. Theme readability

Check each theme on each screen and mark any text or button contrast issue.

- [ ] Light - Home
- [ ] Light - Roadmap
- [ ] Light - Quiz
- [ ] Light - Settings
- [ ] Dark - Home
- [ ] Dark - Roadmap
- [ ] Dark - Quiz
- [ ] Dark - Settings
- [ ] Blue - Home
- [ ] Blue - Roadmap
- [ ] Blue - Quiz
- [ ] Blue - Settings

Use the report template to describe text, icon, or button contrast issues.

## 10. Persistence

- [ ] Force-stop the app
- [ ] Reopen the app
- [ ] Progress remains
- [ ] Notes remain
- [ ] Theme remains
- [ ] Career remains

## 11. Known technical checks

- [ ] External HTTPS links open
- [ ] No obvious exception text is shown to the user on the happy path
- [ ] App label is CyberPath
- [ ] CyberPath icon appears correctly in the launcher

## Suspected blockers from code review

No obvious blockers preventing the app from running were identified during checklist preparation. Verify all items above with a real device run before starting Phase 1.
