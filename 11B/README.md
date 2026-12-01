# CS110 Action 11B — Relay Outpost

## Run the project

Open Godot 4.5.1, choose Import, and select `11B/EngineProject/project.godot`. Press F5.

You play a courier who needs to restore a relay to unlock the exit. Move with the arrow keys. Press E near the terminal to activate the relay. Press R to reset. Press H to compare the scene with and without the range cue.

## Story to code

| Story piece | Engine implementation |
| --- | --- |
| Courier moves toward the relay | The Courier scene node is an instance of `CharacterBody2D`. Its script exports `speed`, reads arrow-key actions, assigns velocity, and calls `move_and_slide()` in `_physics_process()`. |
| Courier tries to activate the relay | `Outpost.gd` receives the E key in `_unhandled_key_input()`. It checks the distance from the courier to the terminal. |
| Gate unlocks | When the courier is within 86 pixels, `interact()` sets `gate_open`, removes the gate's collision, changes the terminal light, and updates the status. |
| Courier presses E again | The script reports the gate is already open. The activation count stays at one. |

In C#, a class defines fields, properties, and methods. An object is one instance of a class. In Godot, the Courier is a node instance with a script. The exported speed is editable in the Inspector. The engine triggers its physics callback, which reads the speed and changes the visible position. This extends the automatic movement from [Action 11A](../11A/) with input-controlled movement.

Built-in capability: Godot Engine 4.5.1, `CharacterBody2D` and the `Input` singleton. GDScript exposes both names directly. In Godot C#, `using Godot;` brings types in the `Godot` namespace into scope. The directive does not install an engine package. This project uses built-in APIs and drawn shapes.

The courier, wall, and gate are created with the scene. Activating the relay changes existing state and creates no new gameplay nodes. Reset reloads the scene and restores the original gate and player state.

[Godot CharacterBody2D documentation](https://docs.godotengine.org/en/4.5/classes/class_characterbody2d.html) · [Godot Input documentation](https://docs.godotengine.org/en/4.5/classes/class_input.html)

## Evidence and handoff

- [Reading notes and summit board prompts](Evidence/Reading-Notes.md)
- [Mission board, Attention Accord, and playtest record](Evidence/Plan-and-Tests.md)
- Personal GitHub URL: [confirm the URL you will submit]
- Working mode: Solo route prepared. If you worked with a team, add its verified URL, agreed lead, and your contribution.
- Add your finished personal report, editable backup, and board images exported from [The Development Road](https://courses.addp2p.com/development-road/). Record your actual observations and reading responses first.
- Place `11B` next to `11A` in your personal repository. Commit and push. Open the pushed project files, report, and images, and verify instructor access. Submit the personal repository URL in [Canvas Action 11B](https://sbccd.instructure.com/courses/66804/assignments/1917614).
