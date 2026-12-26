# Spec Delta

## ADDED Requirements

### Requirement: Default character
The system SHALL ensure on startup that a default character (id "000", name "Steve", portrait "000") exists and load it as the current character.

#### Scenario: First start
- **WHEN** the character manager is ready and no character "000" exists
- **THEN** "Steve" is created and saved, then loaded as the current character

## MODIFIED Requirements

### Requirement: Player movement
The system SHALL move the player with the move_left/right/up/down input vector at speed 200, multiplied by 1.4 while sprint is held. The use_potion action uses a healing potion. Movement animation switches between moving and idle; the classic player flips its sprite horizontally when moving right. The camera limits can be set per level.

#### Scenario: Sprinting
- **WHEN** sprint is held while moving
- **THEN** speed is 280

#### Scenario: Standing still
- **WHEN** no direction is pressed
- **THEN** the idle animation condition is set

## REMOVED Requirements

### Requirement: Default and RPG characters
**Reason**: The combined requirement includes the removed procedural RPG-character behavior.
**Migration**: Default-character startup behavior is retained under "Default character"; no RPG character is created.

#### Scenario: RPG character creation is retired
- **WHEN** a classic game starts
- **THEN** no separate RPG character is created
