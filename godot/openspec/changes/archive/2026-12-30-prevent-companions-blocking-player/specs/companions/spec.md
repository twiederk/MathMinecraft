# Spec Delta

## ADDED Requirements

### Requirement: Following companions do not block the player
The system SHALL prevent physical collision between the player and each Wolf or Allay from the moment it starts following that player, while preserving its collisions with the world and other companions.

#### Scenario: Newly picked-up companion
- **WHEN** a player picks up a Wolf or Allay and it starts following
- **THEN** the player and that companion can move through each other without blocking

#### Scenario: Restored follower
- **WHEN** a saved Wolf is restored as a follower at level start
- **THEN** the player and the Wolf can move through each other without blocking

#### Scenario: Other collisions remain intact
- **WHEN** a following companion encounters the world or another companion
- **THEN** its existing physical collision behavior with that object remains unchanged

#### Scenario: Pickup remains available
- **WHEN** a player enters the pickup area of a companion that is not yet following
- **THEN** the companion can still be picked up
