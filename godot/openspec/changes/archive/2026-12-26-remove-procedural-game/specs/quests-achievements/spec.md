# Spec Delta

## ADDED Requirements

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

## REMOVED Requirements

### Requirement: Achievement reset and recent unlocks
**Reason**: The existing contract also covers generated procedural boss quests and generic-game starts.
**Migration**: Classic achievement reset and recent-unlock behavior is retained under "Classic achievement reset and recent unlocks".

#### Scenario: Procedural achievement reset is retired
- **WHEN** a classic game starts
- **THEN** no generated boss quest state is reset or retained

### Requirement: Quest log
**Reason**: The requirement includes procedural floor and generated-boss quest behavior.
**Migration**: Classic quest behavior is retained under "Classic quest log".

#### Scenario: Procedural quests are retired
- **WHEN** the quest log is opened during classic gameplay
- **THEN** no procedural floor or generated-boss quests are shown

### Requirement: Dungeon clear bonus override
**Reason**: Split-based clear bonuses are used only by procedural dungeons.
**Migration**: Classic dungeon achievements retain their default bonus.

#### Scenario: Procedural clear bonus is retired
- **WHEN** a classic dungeon is cleared
- **THEN** its existing classic achievement bonus applies without a split-based override

### Requirement: Generated boss quests and achievements
**Reason**: Generated boss quests and their per-floor achievements are procedural-only.
**Migration**: Classic achievement and quest behavior remains unchanged.

#### Scenario: Generated boss quests are retired
- **WHEN** a boss is defeated in classic gameplay
- **THEN** no generated procedural quest or achievement is created

