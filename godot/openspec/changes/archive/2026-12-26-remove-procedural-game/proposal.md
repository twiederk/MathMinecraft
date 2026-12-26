# Proposal

## Why

The project is keeping two gameplay modes and their supporting systems even though only the classic game should remain. Removing the procedural mode will simplify the start menu and eliminate its code, assets, quests, and legacy RPG character without disturbing the classic game.

## What Changes

- Remove the generic-game start button and flow; rename "Klassisches Spiel starten" to "Spiel starten".
- Delete the contents of `res://procedural/` and `classic/procedural_game_session.gd`, then remove procedural-only session APIs, RPG-character creation, and generated floor/boss quest support.
- Remove procedural-only catalog entries and references, while retaining classic items, achievements, quests, inventory, and game flow.
- Delete the legacy `rpg_default` character save on startup; preserve all other saved characters.
- Remove tests that exclusively cover procedural behavior and update mixed tests to retain coverage of classic behavior.

Out of scope: changes to classic gameplay, classic dungeon achievements and quests, normal/timed scoring, or any saved character other than the legacy `rpg_default` record.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `procedural-dungeon`: remove the procedural dungeon capability and all of its requirements.
- `game-ui-menus`: expose only the classic start action and remove procedural run startup.
- `quests-achievements`: retain classic quests and achievements while removing procedural floor and generated-boss quests.
- `character-inventory`: remove procedural RPG-character behavior and movement requirements.
- `items-loot`: remove the procedural RPG item set and dungeon-level item-generation contract.
- `save-load`: remove generic-mode character creation and delete only the legacy `rpg_default` save.
- `scoring-highscore`: remove the procedural-dungeon exit from score-entry behavior.

## Impact

Affected areas include the start-menu scene and script; `GameSession` and its procedural session; the `procedural/` assets and scripts; character and save management; item catalogs; quest and achievement handling; and procedural-specific or mixed GUT tests. Classic gameplay, its quest/achievement behavior, and other character saves remain supported.
