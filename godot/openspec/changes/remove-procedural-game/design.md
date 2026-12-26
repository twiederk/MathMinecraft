# Design

## Context

See proposal.md for motivation and specs for the behavior contract. The current start menu calls procedural startup through `GameSession`; `GameSession` owns a `ProceduralGameSession` and exposes its progression APIs. The quest log and achievement manager branch on that mode, while the shared item catalog and character manager reference resources under `res://procedural/`. Character saves are stored separately as `<id>.save` files under `user://characters/`.

## Goals / Non-Goals

**Goals:**
- Remove the procedural mode and its assets without leaving invalid scene, resource, or script references.
- Preserve classic gameplay, classic quest and achievement behavior, and every character save other than `rpg_default`.
- Keep the project runnable after each implementation phase.

**Non-Goals:**
- Migrate procedural RPG equipment or progress into classic characters.
- Change general character-save formats, classic item behavior, or classic dungeon achievements.

## Decisions

### Remove the entry point and its session surface

Change the start-menu scene to expose one start button labeled "Spiel starten" and remove the generic-start handler. Remove the procedural run type, embedded session, startup flow, and forwarding APIs from `GameSession` together with `classic/procedural_game_session.gd` and `res://procedural/`. Keep the classic reset, scoring, difficulty, timer, and scene transition behavior.

**Alternative considered:** Leave the procedural code dormant behind a hidden or disabled button. Rejected because the request removes the feature and retaining it leaves a large, unsupported dependency surface.

### Make quests and achievements classic-only

Have `QuestLog` construct the existing seven classic quests without a run-type branch. Remove procedural floor progress and generated-boss quest/achievement bookkeeping, including the split-based location bonus override. Keep normal location tracking and default dungeon achievements, which are used by classic gameplay. Remove the procedural-world dependency and error path from the quest-log GUI.

**Alternative considered:** Keep generic generated-boss bookkeeping for future use. Rejected because its only current producer and consumer are the procedural dungeon and its quests.

### Remove only procedural-owned resource and character references

Delete RPG-only entries that point from `items/item_catalog.tres` into the procedural folder, and remove the RPG character factory and its knife preload. Retain all classic catalog entries and shared character/inventory behavior. Remove obsolete RPG-only requirements and tests, but preserve classic coverage in mixed test suites.

**Alternative considered:** Move RPG items elsewhere to keep them available. Rejected because the RPG mode and its dedicated character are being removed, and no classic gameplay requirement depends on those entries.

### Delete the one legacy RPG save

Before normal character selection at startup, remove only the `rpg_default.save` record through the save manager's existing character path. Do not clear the character directory or alter other ids. Treat a failed deletion as an explicit error rather than silently leaving the retired character selectable.

**Alternative considered:** Leave the old record in the character list or map it to a classic character. Rejected because the user explicitly requested deletion of the old RPG character; migration would also preserve equipment from the removed item set.

### Keep removal and reverse-reference cleanup together

First make the menu classic-only while leaving the game runnable. Then remove the procedural tree and all code, resource, and test references to it in one cohesive phase. This avoids a completed phase where deleted resources or removed session APIs are still referenced by loaded scenes or scripts.

## Risks / Trade-offs

- **Missed references to procedural assets →** Search project scripts, scenes, resources, and tests for `res://procedural/` and old session/quest symbols before running the prescribed test batch.
- **Classic dungeon behavior accidentally removed with procedural bonuses →** Keep default location achievement tracking and its classic tests; remove only the split-based override and generated quest paths.
- **Legacy character deletion affects unrelated saves →** Restrict cleanup to the exact `rpg_default` id and test that another saved character remains available.
- **Removed save cannot be restored by reverting code →** This is the requested deletion; no other save files are changed.

## Migration Plan

1. Remove the generic start entry and rename the classic button.
2. In a runnable change, remove the procedural session, folder, RPG-only resources and character path, procedural quest/achievement behavior, and all reverse references. Remove only `user://characters/rpg_default.save` before character selection.
3. Remove procedural-only test files and cases, retain classic cases, then run `test_ING.bat` and confirm no procedural asset references remain.

Rollback restores source and assets but does not restore the explicitly deleted `rpg_default.save`; other character saves are unaffected.

## Open Questions

None.
