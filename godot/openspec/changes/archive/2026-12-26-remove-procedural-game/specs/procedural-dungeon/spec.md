# Spec Delta

## REMOVED Requirements

### Requirement: Procedural dungeon selection
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; the classic game remains available.

#### Scenario: Dungeon selection is retired
- **WHEN** a new game starts
- **THEN** no procedural dungeon plan is created or selected

### Requirement: Slime dungeon enemy roster
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; the classic game remains available.

#### Scenario: Slime roster is retired
- **WHEN** a new game starts
- **THEN** no procedural slime roster is generated

### Requirement: Level configuration growth
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; the classic game remains available.

#### Scenario: Procedural level configuration is retired
- **WHEN** a new game starts
- **THEN** no procedural level configuration is created

### Requirement: Level configs are stable per run
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; the classic game remains available.

#### Scenario: Procedural floor plans are retired
- **WHEN** a new game starts
- **THEN** no procedural floor plan or per-floor state is created

### Requirement: Clear bonus
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic location achievements retain their existing default bonuses.

#### Scenario: Procedural clear bonuses are retired
- **WHEN** a location is cleared in classic gameplay
- **THEN** its existing classic achievement behavior is used without a procedural split bonus

### Requirement: Room layout generation
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic world layouts remain unchanged.

#### Scenario: Procedural room generation is retired
- **WHEN** a new game starts
- **THEN** no procedural room layout is generated

### Requirement: Start, end and entrances
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic world navigation remains unchanged.

#### Scenario: Procedural entrances are retired
- **WHEN** a new game starts
- **THEN** no procedural dungeon entrances or endpoints are created

### Requirement: Tiered content by room progress
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic encounters remain unchanged.

#### Scenario: Procedural room tiers are retired
- **WHEN** a new game starts
- **THEN** no procedural room tiers or tiered content are generated

### Requirement: Enemy placement
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic enemy placement remains unchanged.

#### Scenario: Procedural enemy placement is retired
- **WHEN** a new game starts
- **THEN** no enemies are placed by a procedural dungeon generator

### Requirement: Item placement
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic item placement remains unchanged.

#### Scenario: Procedural item placement is retired
- **WHEN** a new game starts
- **THEN** no items are placed by a procedural dungeon generator

### Requirement: Goblin Chief prepared room
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic encounters remain unchanged.

#### Scenario: Prepared goblin rooms are retired
- **WHEN** a new game starts
- **THEN** no procedural boss room is reserved

### Requirement: Goblin Chief identity and placement
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic enemy behavior remains unchanged.

#### Scenario: Procedural goblin bosses are retired
- **WHEN** a new game starts
- **THEN** no procedural goblin boss is created

### Requirement: Prepared encounter regeneration
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic encounters remain unchanged.

#### Scenario: Prepared encounter regeneration is retired
- **WHEN** a player returns to a classic area
- **THEN** no procedural boss encounter is regenerated

### Requirement: Dungeon rendering
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic world rendering remains unchanged.

#### Scenario: Procedural dungeon rendering is retired
- **WHEN** a new game starts
- **THEN** no procedural dungeon level is rendered

### Requirement: Stairs navigation
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic world navigation remains unchanged.

#### Scenario: Procedural stair navigation is retired
- **WHEN** a new game starts
- **THEN** no procedural stairs or floor transitions are available

### Requirement: Leaving the dungeon
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic game-ending and highscore behavior remain unchanged.

#### Scenario: Procedural dungeon exit is retired
- **WHEN** a player finishes a classic game
- **THEN** the existing classic end-of-game routing is used

### Requirement: Cleared enemies stay gone
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic enemy persistence remains unchanged.

#### Scenario: Procedural enemy persistence is retired
- **WHEN** a classic area is loaded
- **THEN** no procedural per-floor enemy state is read or written

### Requirement: Picked-up items stay gone
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic item behavior remains unchanged.

#### Scenario: Procedural item persistence is retired
- **WHEN** a classic area is loaded
- **THEN** no procedural per-floor item state is read or written

### Requirement: Loot drops are not remembered
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic loot behavior remains unchanged.

#### Scenario: Procedural loot persistence rules are retired
- **WHEN** an enemy drops loot in classic gameplay
- **THEN** classic loot behavior applies without procedural floor tracking

### Requirement: Cleared state lasts for the run
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic session reset behavior remains unchanged.

#### Scenario: Procedural run state is retired
- **WHEN** a classic game is reset
- **THEN** no procedural enemy or item state exists to retain

### Requirement: Goblin-only random encounter roster
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic enemy rosters remain unchanged.

#### Scenario: Procedural goblin roster is retired
- **WHEN** a new game starts
- **THEN** no procedural goblin encounter roster is generated

### Requirement: Goblin variant roles and equipment
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic enemy roles remain unchanged.

#### Scenario: Procedural goblin variants are retired
- **WHEN** a new game starts
- **THEN** no procedural goblin variants are generated

### Requirement: Goblin equipment drops
**Reason**: Procedural gameplay is being removed.
**Migration**: Classic enemy loot definitions remain unchanged.

#### Scenario: Procedural goblin drops are retired
- **WHEN** a classic enemy is defeated
- **THEN** its classic loot definitions apply without procedural goblin drops

### Requirement: Boss-driven dungeon depth
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic world progression remains unchanged.

#### Scenario: Procedural dungeon depth is retired
- **WHEN** a new game starts
- **THEN** no boss catalog determines procedural dungeon depth

### Requirement: Goblin boss roster
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic enemy catalogs remain unchanged.

#### Scenario: Procedural goblin bosses are retired
- **WHEN** a new game starts
- **THEN** no procedural goblin boss catalog is loaded

### Requirement: Goblin asset naming
**Reason**: Procedural gameplay is being removed.
**Migration**: No replacement; classic asset naming remains unchanged.

#### Scenario: Procedural goblin assets are retired
- **WHEN** a new game starts
- **THEN** no procedural goblin asset is loaded
