extends GutTest


const STATIC_ENEMY_SCENE = preload("res://enemies/zombie.tscn")


func test_static_enemy_keeps_configured_sprite_frame():
	# arrange
	var static_enemy := STATIC_ENEMY_SCENE.instantiate() as Enemy
	var sprite := static_enemy.get_node("Sprite2D") as Sprite2D
	var expected_frame := sprite.frame

	# act
	add_child_autofree(static_enemy)

	# assert
	assert_eq(sprite.frame, expected_frame)
