# Spec Delta

## ADDED Requirements

### Requirement: Legacy RPG character cleanup
The system SHALL delete the saved character with id "rpg_default" on startup before making characters available for selection, while leaving all other saved characters unchanged.

#### Scenario: Remove the legacy RPG character
- **WHEN** a saved character with id "rpg_default" exists at startup
- **THEN** its save is removed and all other saved characters remain available

## REMOVED Requirements

### Requirement: Generic mode character
**Reason**: The generic procedural game mode and its dedicated character are being removed.
**Migration**: Players continue with their selected classic character; the obsolete "rpg_default" save is removed at startup.

#### Scenario: Generic character creation is retired
- **WHEN** the game starts
- **THEN** no generic-mode character is created or saved
