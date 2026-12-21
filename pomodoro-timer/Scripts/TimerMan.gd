extends Control

@onready var Counter = $Timer

var current_M: int
var current_S: int

var Has_started = false
var time_amt
func _on_timer_timeout() -> void:
	current_M = int(time_amt / 60)
	current_S = int(time_amt - current_M * 60)
	$Current_Time.text = "%02d:%02d" % [current_M,current_S]
	pass # Replace with function body.

func _process(delta: float) -> void:
	$Current_Time.text = "%02d:%02d" % [current_M,current_S]
	print("%02d:%02d" % [current_M,current_S])
	pass

func _on_start_timer_pressed() -> void:
	if $Time_Selection_Section.visible == false:
		$Time_Selection_Section.visible = true
		$"Start_Timer_Section/Start Timer".text = "close time"
	else:
		$Time_Selection_Section.visible = false
		$"Start_Timer_Section/Start Timer".text = "Start time"
		
	pass # Replace with function body.


func _on_ten_minutes_pressed() -> void:
	time_amt = 559
	Counter.start(time_amt)
	print(Counter.time_left)
	pass # Replace with function body.

func StartCountdown():
	Has_started = true
	Counter.start(time_amt)
	pass
