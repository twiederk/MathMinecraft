extends GutTest


func test_quest_without_an_achievement_returns_its_title():
	# arrange
	var quest := Quest.new("dungeon", "Erobere den Dungeon", "Besiege alle Bewohner des Dungeons.")

	# act
	var title := quest.get_title()

	# assert
	assert_eq("Erobere den Dungeon", title)


func test_title_includes_the_formatted_achievement_bonus():
	# arrange
	var quest := Quest.new("dungeon", "Erobere 4 Dungeons", "Besiege alle Bewohner von 4 Dungeons.", "dungeon_4")

	# act
	var title := quest.get_title()

	# assert
	assert_eq("Erobere 4 Dungeons (+2.000 Punkte)", title)
