# Spec Delta

## ADDED Requirements

### Requirement: Classic item resources
The system SHALL describe items as resources with id, name and icon. Weapons carry damage, armor carries an armor value, and goods carry a type (OTHER or HEALING_POTION).

#### Scenario: Classic item stats
- **WHEN** an iron sword and iron helmet are loaded
- **THEN** their damage and armor values are available as 3

## REMOVED Requirements

### Requirement: Item resources
**Reason**: The existing level rules and dungeon-level eligibility contract belong to procedural item generation.
**Migration**: Classic item identity and stats remain covered by "Classic item resources".

#### Scenario: Dungeon item levels are retired
- **WHEN** the classic game starts
- **THEN** no procedural dungeon-level item selection contract applies

### Requirement: RPG item set
**Reason**: The RPG item set is used only by procedural gameplay, which is being removed.
**Migration**: The classic item set remains available; the old RPG character save is deleted.

#### Scenario: RPG item set is retired
- **WHEN** the classic game is started
- **THEN** no procedural RPG-only item set is loaded
