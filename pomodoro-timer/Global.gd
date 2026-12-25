extends Node

signal MarkComplete(task_title: String)
signal SlimeMarkedTask(TitleName: String)
signal CreateCustomTime(CustomTime_M, CustomTime_S)
signal UpdatePosition
var CustomTime_M: int
var CustomTime_S: int
var has_Panel_opened:bool
var session = 0
var save_path := "user://player_data.ini"


#var To_Do_TaskPanel: Panel
#var tween: Tween
#var control_parent: Control
#var base_position: Vector2
#var scale_on_hover: Vector2 = Vector2(1.08, 1.08)
#var animation_duration: float = 0.25

var Random_Motivation = [
  "The only way to do great work is to love what you do.",
  "Success is not final, failure is not fatal: it is the courage to continue that counts.",
  "Believe you can and you're halfway there.",
  "Don't watch the clock; do what it does. Keep going.",
  "The future belongs to those who believe in the beauty of their dreams.",
  "Hardships often prepare ordinary people for an extraordinary destiny.",
  "Your time is limited, don't waste it living someone else's life.",
  "It does not matter how slowly you go as long as you do not stop.",
  "Everything you've ever wanted is on the other side of fear.",
  "Dream big and dare to fail.",
  "Start where you are. Use what you have. Do what you can.",
  "Opportunities don't happen. You create them.",
  "Act as if what you do makes a difference. It does.",
  "Success usually comes to those who are too busy to be looking for it.",
  "What you get by achieving your goals is not as important as what you become by achieving your goals."
];

func _ready() -> void:
	pass
