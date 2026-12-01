# Base tests

Open BaseTest.tscn in Godot. Select the Move, Turn, or Color child of MyMarker to edit the exported values in the Inspector. Run each trial from the same starting position and stop after about three seconds.

| Trial | Prediction at about 3 seconds | Your result and capture |
| --- | --- | --- |
| Speed 1, tint cyan, turn 90 | X near 3, about 270 degrees of total turn, cyan | [fill in] |
| Speed 0 | X stays at 0, rotation continues | [fill in] |
| Speed 2 | X near 6, rotation continues at the same rate | [fill in] |
| Orange tint set while stopped | Marker starts orange on the next run | [fill in] |

Capture the scene tree and Inspector setup plus a running result. During play, use the Remote scene tree to inspect the live position. The displayed angle might wrap, so compare the orientation rather than requiring the Inspector to show 270.

Personal explanation and difficulty: [explain the callback and visible result in your own words, then record any error and how you checked it]

Project check in Godot 4.5.1: at a fixed half-second interval, speeds 0, 1, and 2 moved the marker 0, 0.5, and 1 unit. The turn callback applied 45 degrees. Cyan appeared at startup, orange appeared when set before startup, and Godot invoked both movement and rotation callbacks in a running scene. These checks came from a headless project run.
