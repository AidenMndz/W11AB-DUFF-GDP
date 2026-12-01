# CS110 Action 11A — From C# to Game Engines

Personal GitHub URL: [add your repository URL]
 
Working solo. If you worked with a team, replace this line with its repository URL and add your contribution to the team index.

## Open the project

In Godot 4.5.1, choose Import and select `11A/EngineProject/project.godot`. The project uses standard Godot and GDScript under the assignment’s “Another engine / language” route.

| Scene | What to observe |
| --- | --- |
| [BaseTest](EngineProject/BaseTest.tscn) | Press F5. One cyan marker moves along world X at 1 unit per second and turns around Y at 90 degrees per second. |
| [BoundaryExperiment](EngineProject/BoundaryExperiment.tscn) | Open the scene and press F6. The marker stops moving at X = 3 and keeps rotating. |
| [EngineTransfer11A](EngineProject/EngineTransfer11A.tscn) | Open the scene and press F6. Both markers use MyMarker.tscn. The second starts offset and moves twice as fast. |

## Engine notes

A class defines data and methods. An object is one instance of a class. A field holds a value. A C# property controls access to a value through its getter or setter. A method performs an action. In Godot, `@export var speed` exposes the movement rate in the Inspector.

In a C# loop, I would update an X coordinate with `x += speed * elapsedSeconds`. Godot calls `_process(delta)` each frame. The [Move script](EngineProject/scripts/move.gd) reads the speed and applies the change to the marker's world position. The engine then draws the object at its new position.

The [Turn script](EngineProject/scripts/turn.gd) uses the same frame time and converts degrees to radians for `rotate_y()`. Godot calls `_ready()` when the node is ready. The [Color script](EngineProject/scripts/color.gd) uses this callback to create a material and apply the startup tint.

## Reuse and memory

[MyMarker.tscn](EngineProject/MyMarker.tscn) stores the mesh and three behavior nodes. Each instance has its own transform, speed, and material override. In the comparison scene, the first moves 3 units in 3 seconds. The second moves 6 units in the same time.

Claim checked: “Saving a prefab means any number of bullet instances use no extra runtime memory.” A saved scene stores a reusable setup. Each active instance still needs memory for its nodes and state. Scene instancing does not remove old bullets or pool them by itself. A lifetime rule removes old bullets, and a bounded pool reuses a set of objects.

Sources: [Godot Node callbacks](https://docs.godotengine.org/en/4.5/classes/class_node.html), [GDScript exports](https://docs.godotengine.org/en/4.5/tutorials/scripting/gdscript/gdscript_exports.html), [Godot scene instancing](https://docs.godotengine.org/en/4.5/tutorials/scripting/nodes_and_scene_instances.html).

## Personal evidence and submission

1. Complete the [Attention Accord and whiteboard](Evidence/Whiteboard/Attention-Accord.md). Add your board capture, personal sketch, and annotated lecture notes.
2. Run the [base tests](Evidence/BaseTests/Tests.md) and [extension](Evidence/Extension/Experiment.md). Add your own results and screenshots. The test notes include separate automated project checks.
3. Compare your promised contribution with what you returned. Record one discovery, one difficulty, and what you learned from the debrief or solo review.
4. Fill in your GitHub URL at the top and update the [course preparation receipt](preparation-receipt.json) by downloading a fresh one from the assignment after recording your declarations.
5. Upload the whole `11A` folder to your personal GitHub repository. Check the latest files, images, README links, and instructor access after pushing. If teamed, check the team links too.
6. Paste the personal repository URL into [Canvas Action 11A](https://sbccd.instructure.com/courses/66804/assignments/1917329) and check for confirmation.

GitHub checks:
- Local project and personal repository before work: [record what you checked]
- Latest push, README links, and images: [record what you checked]
- Instructor access: [record the result]
- Team links, if applicable: [record the result]
