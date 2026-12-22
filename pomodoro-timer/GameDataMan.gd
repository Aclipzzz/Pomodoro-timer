# res://GameDataMan.gd
extends Node

const SAVE_PATH = "user://save.tres"

func save_score(value: int) -> void:
	var data = SaveData.new()
	data.score = value
	ResourceSaver.save(data, SAVE_PATH)
	print("wewe")

func load_score() -> int:
	if FileAccess.file_exists(SAVE_PATH):
		var data = ResourceLoader.load(SAVE_PATH) as SaveData
		if data:
			return data.score
	return 0
