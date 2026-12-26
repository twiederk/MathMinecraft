extends GutTest

const QUEST_LOG_GUI_SCENE := preload("res://quests/quest_log_gui.tscn")


func test_classic_quest_log_keeps_the_seven_classic_rows():
	# arrange
	var quest_log_gui: QuestLogGui = add_child_autofree(QUEST_LOG_GUI_SCENE.instantiate())

	# act
	quest_log_gui._show_menu()

	# assert
	assert_eq(7, quest_log_gui.quest_list.get_child_count())
	assert_eq(
		"Erobere 4 Dungeons (+2.000 Punkte)",
		quest_log_gui.quest_list.get_child(0).get_node("TextBox/TitleLabel").text
	)
