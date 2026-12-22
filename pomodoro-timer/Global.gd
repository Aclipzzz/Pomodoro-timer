extends Node


signal CreateCustomTime(CustomTime_M, CustomTime_S)
var CustomTime_M: int
var CustomTime_S: int

var session = 0
var save_path := "user://player_data.ini"
