# Extension experiment

Question: Does a world X boundary stop the marker without stopping rotation?

Prediction: At Speed 1, the marker reaches X = 3 at about three seconds. X stays at 3 after that. The marker keeps turning.

Change: Open BoundaryExperiment.tscn and run it with F6. This scene enables Stop at Boundary on the Move node. The base scene keeps this switch off.

Your observed position and rotation before and after the boundary: [fill in after running]

Your screenshot or exact error and next step: [add the file and note here]

Your interpretation and how you would use this behavior: [fill in]

Project check in Godot 4.5.1: the Move callback stopped at X = 3 and stayed there after another update. Turn still applied a 45-degree change for a half-second update. The comparison scene also passed a separate check for different movement rates and separate material overrides.

For the reuse comparison, run EngineTransfer11A.tscn and record the two positions after about three seconds. Note the offset starting position on MyMarkerFast. Compare distance traveled rather than raw position.
