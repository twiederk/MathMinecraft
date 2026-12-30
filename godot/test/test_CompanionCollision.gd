extends GutTest

const PLAYER_SCENE: PackedScene = preload("res://classic/player.tscn")
const WOLF_SCENE: PackedScene = preload("res://companions/wolf.tscn")
const ALLAY_SCENE: PackedScene = preload("res://companions/allay.tscn")

var player: Player
var companion: Companion
var previous_character: Character


func before_each() -> void:
	previous_character = CharacterManager.current
	CharacterManager.current = Character.new()


func after_each() -> void:
	CharacterManager.current = previous_character
	previous_character = null


func _make_pair(scene: PackedScene, player_position: Vector2, companion_position: Vector2) -> void:
	player = PLAYER_SCENE.instantiate()
	player.position = player_position
	add_child_autofree(player)
	player.set_physics_process(false)
	companion = scene.instantiate()
	companion.position = companion_position
	add_child_autofree(companion)
	companion.set_physics_process(false)


func test_followers_do_not_block_either_body(parameters = use_parameters([
	[WOLF_SCENE, true], [WOLF_SCENE, false],
	[ALLAY_SCENE, true], [ALLAY_SCENE, false]
])):
	# arrange
	var player_moves: bool = parameters[1]
	_make_pair(parameters[0], Vector2.ZERO if player_moves else Vector2(60, 0), Vector2(60, 0) if player_moves else Vector2.ZERO)
	companion.start_following(player)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var mover: CharacterBody2D = companion
	if player_moves:
		mover = player

	# act
	var blocked := mover.test_move(mover.global_transform, Vector2(100, 0))

	# assert
	assert_false(blocked, "Following companions and the player must not block each other")


func test_followers_still_collide_with_world_and_other_companions(parameters = use_parameters([
	[WOLF_SCENE, false], [WOLF_SCENE, true],
	[ALLAY_SCENE, false], [ALLAY_SCENE, true]
])):
	# arrange
	_make_pair(parameters[0], Vector2(500, 0), Vector2.ZERO)
	companion.start_following(player)
	if parameters[1]:
		var other: Companion = WOLF_SCENE.instantiate()
		other.position = Vector2(60, 0)
		add_child_autofree(other)
		other.set_physics_process(false)
	else:
		var wall := StaticBody2D.new()
		wall.collision_layer = 2
		wall.position = Vector2(60, 0)
		var shape := CollisionShape2D.new()
		shape.shape = RectangleShape2D.new()
		wall.add_child(shape)
		add_child_autofree(wall)
	await get_tree().physics_frame
	await get_tree().physics_frame

	# act
	var blocked := companion.test_move(companion.global_transform, Vector2(100, 0))

	# assert
	assert_true(blocked, "Following must not remove collisions with other bodies")


func test_restored_wolf_does_not_block_player(reuse_existing = use_parameters([true, false])):
	# arrange
	CharacterManager.current.companions.append("Wolf")
	player = PLAYER_SCENE.instantiate()
	add_child_autofree(player)
	player.set_physics_process(false)
	var companions_root := Node2D.new()
	add_child_autofree(companions_root)
	if reuse_existing:
		var existing: Companion = WOLF_SCENE.instantiate()
		companions_root.add_child(existing)
		existing.set_physics_process(false)
	var setup: CompanionSetup = autofree(CompanionSetup.new(companions_root, player))

	# act
	setup.setup()

	# assert
	assert_eq(companions_root.get_child_count(), 1)
	var restored: Companion = companions_root.get_child(0)
	assert_true(restored.is_following)
	assert_same(restored.player_reference, player)
	assert_eq(restored.global_position, player.global_position + Vector2(40, 0))
	await get_tree().physics_frame
	await get_tree().physics_frame
	assert_false(player.test_move(player.global_transform, Vector2(100, 0)))
	assert_false(restored.test_move(restored.global_transform, Vector2(-100, 0)))
