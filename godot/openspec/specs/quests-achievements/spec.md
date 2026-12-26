# Quests and Achievements Specification

## Purpose
Tracks player progress toward fixed achievements (items collected, locations conquered, bosses defeated), awards bonus points on unlock, and presents the progress as a quest log, unlock popups and recent-badge icons.

## Requirements

### Requirement: Achievement catalogue
The system SHALL define a baseline set of achievements, each with a title, description, target count, progress type, badge graphic and bonus points: "eyes_4" (4 Enderaugen, 250), "eyes_8" (8, 500), "eyes_12" (12, 1000), "lighter" (250), "enderdragon" (1000), "nether" (1000), "woodland_mansion" (1000), "nether_fortress" (1500), "dungeon" (1 dungeon, 500, repeatable) and "dungeon_4" (4 dungeons, 2000).

#### Scenario: Achievement lookup
- **WHEN** the achievement "eyes_12" is looked up
- **THEN** it has target 12, progress type "eyes_of_ender" and bonus 1000

### Requirement: Progress tracking
The system SHALL maintain a progress counter per type (score, eyes_of_ender, lighter, enderdragon, nether, dungeon) and SHALL unlock every achievement of that type whose target is reached whenever the counter changes.

#### Scenario: Eyes of Ender collected
- **WHEN** the current character's number of Eyes of Ender changes to 4
- **THEN** the progress "eyes_of_ender" is set to 4 and "eyes_4" is unlocked

#### Scenario: Lighter found
- **WHEN** the current character acquires the lighter
- **THEN** the progress "lighter" becomes 1 and the "lighter" achievement is unlocked

#### Scenario: Ender Dragon defeated
- **WHEN** an enemy named "Ender Dragon" is defeated
- **THEN** the progress "enderdragon" is increased by 1 and the "enderdragon" achievement is unlocked

#### Scenario: Nether visited
- **WHEN** the Nether is entered
- **THEN** the progress "nether" is increased by 1 and the "nether" achievement is unlocked on the first visit

### Requirement: One-time and repeatable unlocking
The system SHALL unlock a non-repeatable achievement only once per game start, and SHALL allow repeatable achievements (the single-dungeon achievement) to unlock again each time their condition is met.

#### Scenario: Non-repeatable achievement
- **WHEN** the progress changes again after "nether" was already unlocked
- **THEN** "nether" is not unlocked a second time

#### Scenario: Repeatable dungeon achievement
- **WHEN** a second dungeon is cleared
- **THEN** "dungeon" is unlocked again and its bonus is awarded again

### Requirement: Location conquest
The system SHALL register all enemies that belong to a named location when a level is set up, and SHALL count the location as conquered when the last registered enemy of that location is defeated. All locations whose name begins with "dungeon" SHALL count toward the shared "dungeon" progress.

#### Scenario: Last enemy of a location defeated
- **WHEN** the last remaining registered enemy of "woodland_mansion" is defeated
- **THEN** the "woodland_mansion" achievement is unlocked

#### Scenario: Enemies remain
- **WHEN** an enemy of a location is defeated while other registered enemies of that location are still alive
- **THEN** no location progress is made

#### Scenario: Four dungeons
- **WHEN** the fourth dungeon is cleared
- **THEN** "dungeon_4" is unlocked

### Requirement: Bonus points and score tracking
The system SHALL add an unlocked achievement's bonus to the game score when the bonus is greater than 0, and SHALL feed the current score into the "score" progress after every score change.

#### Scenario: Bonus awarded
- **WHEN** the "lighter" achievement is unlocked
- **THEN** 250 points are added to the game score

### Requirement: Classic achievement reset and recent unlocks
The system SHALL keep the five most recently unlocked achievement ids (oldest dropped first, repeatable ones included each time), and SHALL clear unlocked achievements, progress, recent unlocks and registered locations when a new classic game is started from the start menu. Achievements are not persisted between game starts.

#### Scenario: More than five unlocks
- **WHEN** a sixth achievement is unlocked
- **THEN** only the five most recent ids are retained

#### Scenario: New classic game
- **WHEN** the player starts a classic game from the start menu
- **THEN** all achievements and progress are reset

### Requirement: Classic quest log
Classic gameplay SHALL show only the seven standard quests. Classic quests SHALL use linked achievement status and progress. Progress SHALL be capped at target, with bars and counts only for targets above 1.

#### Scenario: Classic quests in classic gameplay
- **WHEN** the quest log is opened during classic gameplay
- **THEN** it shows the seven classic quests and no procedural objectives

#### Scenario: Capped progress
- **WHEN** the player has collected 15 Eyes of Ender during classic gameplay
- **THEN** the "Aktiviere das Endportal" quest (target 12) reports progress 12 of 12

#### Scenario: Quest completion
- **WHEN** the "nether" achievement is unlocked during classic gameplay
- **THEN** the "Betritt den Nether" quest is completed

### Requirement: Quest log display
The system SHALL show the quest log as an overlay when the quest-log action is pressed while no other overlay is open, hide it when pressed again, and switch to it from the character sheet. Each row SHALL show a mark ("•" open, "✔" completed), the title with its bonus ("(+N Punkte)") when applicable, the hint only while open, and "x / y" progress only while open and the known target exceeds 1. Completed rows SHALL be coloured green. All quest rows SHALL remain accessible when the list exceeds the available panel space.

#### Scenario: Open quest with progress
- **WHEN** the log is shown and 2 of 4 dungeons are cleared
- **THEN** the dungeon row shows its hint and "2 / 4"

#### Scenario: Completed quest
- **WHEN** a quest is completed
- **THEN** its row shows "✔", no hint and no progress text

#### Scenario: Quest list exceeds the panel
- **WHEN** the quest log contains more rows than fit in the panel
- **THEN** the player can access every quest row

### Requirement: Unlock popup and badges
The system SHALL, for each unlocked achievement, play the achievement sound and queue a popup showing the title, description and "+N Punkte!" (if the bonus is above 0), displaying queued popups one after another, each for 5 seconds. The system SHALL show up to five badge icons of the most recent unlocks, newest first, falling back to the dungeon badge if an achievement has no graphic, with empty slots dimmed, and SHALL animate the newest badge on each unlock.

#### Scenario: Two quick unlocks
- **WHEN** two achievements unlock while a popup is showing
- **THEN** the second popup is shown after the first has slid out

#### Scenario: Empty badge slots
- **WHEN** fewer than five achievements have been unlocked
- **THEN** remaining badge slots show no icon and are dimmed
