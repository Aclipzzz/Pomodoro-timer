extends Panel


@export var Task_Table: VBoxContainer

func _on_closemenu_pressed() -> void:
	visible = false
	Global.has_Panel_opened = false
	pass # Replace with function body.
