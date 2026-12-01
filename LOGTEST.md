
# LOGTEST – Test Execution Log

| No. | Test / Command | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| 1 | Initial `flutter test` | All widget tests pass. | AC1 passed, but AC2, AC3 and AC4 failed due to widget finder errors. | Failed |
| 2 | Updated `flutter test` | All five acceptance criteria pass. | AC1, AC2, AC3 and AC5 passed, but AC4 and AC5 had incorrect expected text. | Failed |
| 3 | Final `flutter test` | All five widget tests pass. | All five tests passed successfully. | Passed |
| 4 | `flutter analyze` | No issues found. | No issues found! | Passed |
| 5 | `flutter test --coverage` | All tests pass and coverage is at least 60%. | All five tests passed with 91.43% coverage. | Passed |
</table>
