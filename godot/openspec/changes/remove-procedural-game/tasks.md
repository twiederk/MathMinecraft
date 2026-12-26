# Tasks

## 1. Classic-only start menu

- [ ] 1.1 Change the start-menu button text to "Spiel starten", remove the generic-start button and handler, and add a GUT assertion for the single classic start action; verify the menu tests pass through `test_ING.bat`.

## 2. Remove procedural runtime and dependencies

- [ ] 2.1 Remove procedural run state and forwarding APIs from `GameSession`, delete `classic/procedural_game_session.gd` and all of `res://procedural/`, and remove remaining runtime entry points; verify the Godot 4.8 project loads its main scene headlessly without missing-resource or script errors.
- [ ] 2.2 Make quest-log and achievement handling classic-only, remove generated-boss quests and split-based clear bonuses, and update classic quest/achievement tests; verify the GUT suite passes through `test_ING.bat` with classic dungeon achievement behavior intact.
- [ ] 2.3 Remove the RPG-character factory and procedural item-catalog entries, and delete only the saved `rpg_default` character before normal selection; add a GUT test proving other saved character ids remain, then verify save, character, and item tests pass through `test_ING.bat`.
- [ ] 2.4 Delete tests that exclusively cover procedural gameplay and remove procedural cases or fixtures from mixed tests while retaining classic coverage; verify `test_ING.bat` passes.

## 3. Integration verification

- [ ] 3.1 Search project scripts, scenes, resources, and tests for `res://procedural/`, `ProceduralGameSession`, and generated procedural quest references; verify no runtime or test references remain and `test_ING.bat` reports all tests passing.
