extends Panel


@export var Custom_Time_WARNING: RichTextLabel
func _ready() -> void:
	#Global.SaveGameData()
	#SaveManager.save_score(5)
	#print(SaveManager.load_score())
	pass

func _on_custom_singal_done_pressed() -> void:
	var MinT = $Time_Selector_Text/minute_time_edit
	var SecT = $Time_Selector_Text/Second_time_edit
	var M_Val_txt = int(MinT.text)
	var S_Val_txt = int(SecT.text)
	if MinT.text.strip_edges() == "" || SecT.text.strip_edges() == "":
		Custom_Time_WARNING.visible = true
		print(str(M_Val_txt) + " " + str(S_Val_txt))
		return
	else:
		Global.CreateCustomTime.emit(M_Val_txt, S_Val_txt)
	visible = false
	pass # Replace with function body.


func _on_close_customize_panel_pressed() -> void:
	visible = false
	print("close")
	pass # Replace with function body.
