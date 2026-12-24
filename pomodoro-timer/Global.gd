extends Node

signal MarkComplete(task_title: String)
signal SlimeMarkedTask(TitleName: String)
signal CreateCustomTime(CustomTime_M, CustomTime_S)
var CustomTime_M: int
var CustomTime_S: int

var session = 0
var save_path := "user://player_data.ini"
