extends Node


signal CreateCustomTime(CustomTime_M, CustomTime_S)
var CustomTime_M: int
var CustomTime_S: int

var session = 0
var save_path := "user://player_data.ini"

func SaveGameData():
	var config_file := ConfigFile.new()
	config_file.set_value("Game", "session", session)
	var error := config_file.save(save_path)
	if error:
		print("An error happened while saving data: ", error)

func load() -> void:
	var config_file := ConfigFile.new()
	var error := config_file.load(save_path)
