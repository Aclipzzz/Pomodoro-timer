extends Panel


func _ready() -> void:
	pass

func _on_custom_singal_done_pressed() -> void:
	var M_Val_txt = int($Time_Selector_Text/minute_time_edit.text)
	var S_Val_txt = int($Time_Selector_Text/Second_time_edit.text)
	Global.CreateCustomTime.emit(M_Val_txt, S_Val_txt)
	pass # Replace with function body.
