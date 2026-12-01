# Plan and tests

## Mission board and Attention Accord

Mission pitch: Give a new player one clear goal. Move a courier to a relay and open the exit gate. Check whether the proximity cue makes the activation point easier to find.

Story map: Courier → reach the exit → move to the relay and press E → distance is 86 pixels or less → relay turns green and the gate opens.

Build order: Movement → range check → gate state and collision → verify four cases → compare range cue → export evidence.

Attention promise: Check when E should work. Capture the starting screen, successful activation, and repeat result. Use those captures to explain the rule and decide whether the cue helps.

Use ten minutes to draw and annotate the mission whiteboard. Add who contributed, your actual start and end, time budget, check-in, and what you will do if movement or activation fails. Save the board image with the personal synthesis board.

## Test record

| Test | Expected | Automated Godot 4.5.1 result | Your observation or image |
| --- | --- | --- | --- |
| Hold Right from start | Courier moves right | Passed | |
| Press E from start | Out-of-range status. Gate stays closed. | Passed | |
| Move to within the ring and press E | Green relay, open gate, collision disabled | State, status, and collision passed | |
| Press E again | Already-open status. One activation total. | Passed | |

## Improvement experiment

Prediction: The range cue makes it easier to identify where E will work. From the spawn, press H to turn the cue off, then approach the relay and try E. Press R to reset and repeat with the cue on. Record your attempts or time to activate. Note which trial you ran first because the second attempt benefits from knowing the location.

Automated check: H toggled the cue off and back on. The range check still worked. The headless check did not measure how easy the cue was to use.

Add your actual result, one difficulty and your response, and a comparison of what you promised versus what you returned. Save the notes and screenshots here or link to them from your exported report.
