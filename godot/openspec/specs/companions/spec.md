# companions Specification

## Purpose
Describes companion creatures (Wolf, Allay) that the player can pick up in the classic game, how they follow the player, and how they affect character stats.

## Requirements

### Requirement: Companion pick-up
The system SHALL emit companion_picked_up when a body named "Player" enters a not-yet-following companion's pickup area. The world then records the companion's type (script class name, e.g. "Wolf") in the character's companion list, saves it, and calls the companion's execute().

#### Scenario: First contact
- **WHEN** the player touches a wolf that is not following
- **THEN** "Wolf" is appended to the character's companions

#### Scenario: Already following
- **WHEN** the player touches a companion that is already following
- **THEN** no pick-up signal is emitted

### Requirement: Wolf
The system SHALL play the wolf sound when a wolf is picked up, and each wolf SHALL increase the character's damage by 1.

#### Scenario: Two wolves
- **WHEN** the character has two wolves
- **THEN** get_wolf_count is 2 and damage rises by 2

### Requirement: Allay
The system SHALL, when an Allay is picked up, play the ally sound and permanently increase the character's base armor by 1. After 12 seconds it fades out over 1 second, plays the sound again and is removed. Allays are counted in the character's companion list.

#### Scenario: Allay pick-up
- **WHEN** the player picks up an Allay
- **THEN** base armor increases by 1 and the Allay disappears after about 13 seconds

### Requirement: Following the player
The system SHALL make a following companion move toward the player when farther than the follow distance (80), move away at half follow speed when closer than the minimum distance (40), and stand still in between. Its speed is the follow speed (150) increased when the player is faster, scaling with distance beyond follow distance up to 150 extra, with player speed times 1.15 as top speed. If farther than 400 it teleports to the player.

#### Scenario: Too far
- **WHEN** a follower is more than 400 away
- **THEN** it teleports onto the player and stops

#### Scenario: Too close
- **WHEN** a follower is within 40 of the player
- **THEN** it backs away slowly

### Requirement: Sprite direction
The system SHALL flip a companion's sprite horizontally when moving right and unflip it when moving left.

#### Scenario: Moving right
- **WHEN** the horizontal velocity is positive
- **THEN** the sprite is flipped

### Requirement: Companion setup on level load
The system SHALL, when a level starts, place the character's saved companions: each non-Allay companion reuses a matching companion node in the level or is instantiated from its scene (currently only Wolf), is positioned next to the player at 40 px plus 40 px per slot to the right, and starts following. Allays in the saved list keep their existing level nodes unplaced; Allay nodes not matched by the list are removed.

#### Scenario: Saved wolves
- **WHEN** the character has two wolves and a level starts
- **THEN** two wolves follow the player at offsets 40 and 80

#### Scenario: Unowned Allay
- **WHEN** the character has no Allay
- **THEN** Allay nodes in the level are freed

### Requirement: Companion display
The system SHALL show companion counts ("Wölfe", "Allays") in the character widget and companion icons for Wolf and Allay in the character sheet.

#### Scenario: Sheet icons
- **WHEN** the character has a Wolf
- **THEN** a wolf icon appears in the companion row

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
