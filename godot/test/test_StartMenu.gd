extends GutTest

const START_MENU_SCENE = preload("res://gui/start_menu.tscn")

var start_menu: StartMenu


func before_each():
	start_menu = add_child_autofree(START_MENU_SCENE.instantiate())


func after_each():
	GameSession.game_mode = GameSession.GameMode.NORMAL
	start_menu = null


func test_start_menu_displays_the_current_project_name():
	# arrange
	var expected_title = "Minecraft Mathe"
	
	# act
	var actual_title = start_menu.get_node("CenterContainer/VBoxContainer/TitleLabel").text
	
	# assert
	assert_eq(actual_title, expected_title)


func test_start_menu_uses_the_classic_start_label():
	# arrange
	var expected_label = "Spiel starten"

	# act
	var actual_label = start_menu.start_button.text

	# assert
	assert_eq(actual_label, expected_label)


func test_start_menu_has_no_generic_start_button():
	# arrange
	var button_path = "CenterContainer/VBoxContainer/StartGenericButton"

	# act
	var generic_button = start_menu.get_node_or_null(button_path)

	# assert
	assert_null(generic_button)


func test_game_mode_button_text_matches_normal_mode():
	# arrange
	GameSession.game_mode = GameSession.GameMode.NORMAL
	
	# act
	start_menu._update_game_mode_button()
	
	# assert
	assert_eq(start_menu.game_mode_button.text, "Spielmodus: normal")


func test_game_mode_button_text_matches_timed_run_mode():
	# arrange
	GameSession.game_mode = GameSession.GameMode.TIMED_RUN
	
	# act
	start_menu._update_game_mode_button()
	
	# assert
	assert_eq(start_menu.game_mode_button.text, "Spielmodus: 10 min Lauf")


func test_pressing_the_button_switches_the_mode():
	# arrange
	GameSession.game_mode = GameSession.GameMode.NORMAL
	
	# act
	start_menu._on_game_mode_button_pressed()
	
	# assert
	assert_eq(GameSession.game_mode, GameSession.GameMode.TIMED_RUN)


func test_pressing_the_button_updates_the_label():
	# arrange
	GameSession.game_mode = GameSession.GameMode.NORMAL
	
	# act
	start_menu._on_game_mode_button_pressed()
	
	# assert
	assert_eq(start_menu.game_mode_button.text, "Spielmodus: 10 min Lauf")
