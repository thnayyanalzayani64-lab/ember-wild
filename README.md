# Emberwild — Playable Roblox Beta

Original creature-catching RPG prototype. Built with Luau and Rojo. All creatures, names, world layout, and effects are original.

## Requirements
- Roblox Studio
- Rojo 7.x (VS Code extension or CLI) to sync this source project

## Run
1. Install Roblox Studio and create a new Baseplate experience.
2. Install the Rojo 7 VS Code extension (or Rojo CLI).
3. Open this folder in VS Code and run `rojo serve`.
4. In Roblox Studio, connect the Rojo plugin to the running server.
5. Sync the project. Press **Play** (not Run) to test.
6. Walk to Professor Fern and use the prompt to choose a starter. Walk into the glowing meadow patch to trigger a wild encounter.

## Beta loop
Explore the starter grove → talk to Professor Fern → choose one of three starters → enter the meadow → battle a wild creature → win or lose → return to the grove.

## Controls
- WASD / thumbstick: move
- E: interact with Professor Fern / use the ProximityPrompt
- Battle: click or tap one of the four move buttons

## Notes
- Battle decisions and damage are server-authoritative.
- The prototype uses procedural block-built scenery and simple original creature silhouettes. It intentionally avoids copyrighted creature models, names, music, and animation assets.
- This is an untested prototype; run it in Roblox Studio and check the Output window for errors.
- To publish: use Studio's File → Publish to Roblox.
