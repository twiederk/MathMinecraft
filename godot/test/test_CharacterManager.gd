extends GutTest


func after_each():
	for character_id in ["rpg_default", "test_character"]:
		SaveManager.delete_character(character_id)


func test_ready_deletes_only_the_rpg_save_before_loading_the_default():
	# arrange
	var rpg_character := Character.new()
	rpg_character.id = "rpg_default"
	var other_character := Character.new()
	other_character.id = "test_character"
	SaveManager.save_character(rpg_character)
	SaveManager.save_character(other_character)

	# act
	CharacterManager._ready()

	# assert
	assert_false(SaveManager.character_exists("rpg_default"))
	assert_true(SaveManager.character_exists(other_character.id))
	assert_eq(CharacterManager.current.id, CharacterManager.DEFAULT_CHARACTER_ID)
