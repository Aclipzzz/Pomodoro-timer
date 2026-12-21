extends Control

@onready var Counter = $Timer




func _on_timer_timeout() -> void:
	pass # Replace with function body.


func _on_start_timer_pressed() -> void:
	if $Time_Selection_Section.visible == false:
		$Time_Selection_Section.visible = true
		$"Start_Timer_Section/Start Timer".text = "close time"
	else:
		$Time_Selection_Section.visible = false
		$"Start_Timer_Section/Start Timer".text = "Start time"
	pass # Replace with function body.


func _on_ten_minutes_pressed() -> void:
	StartCountdown(60)
	pass # Replace with function body.

func StartCountdown(time_Amount: int):
	Counter.start(time_Amount)
	pass
