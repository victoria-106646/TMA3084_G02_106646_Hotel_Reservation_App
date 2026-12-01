
# LOGAI – AI Usage Log

| No. | Prompt | What the AI gave | What I changed |
|---|---|---|---|
| 1 | Generate five Flutter widget tests for REQ-12 and AC1–AC5. | Generated five widget tests for form validation, email validation, date selection, booking confirmation and room selection. | Reviewed the generated tests and identified issues with widget finders and test reliability. |
| 2 | Help fix the widget finder errors in the test file. | Suggested checking the Material UI import and moving the original AI draft outside the test folder. | Updated the test import and moved the original AI draft file to the project root. |
| 3 | Fix the duplicate room text finder in AC4. | Suggested using a descendant finder to locate the room text inside the confirmation dialog. | Updated the test to check the room name specifically inside the AlertDialog. |
| 4 | Correct the booking confirmation and room price test failures. | Identified incorrect expected price text and the need to select a room before checking its price. | Changed the expected total to RM150 and selected Standard Room before testing the price update. |
| 5 | Review the final widget tests and help verify the results. | Provided a corrected test implementation for all five acceptance criteria. | Ran flutter test and confirmed that all five tests passed. Also ran flutter analyze and flutter test --coverage. |
</table>
