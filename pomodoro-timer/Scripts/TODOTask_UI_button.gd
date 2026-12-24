extends Button

@export var LabelPan: Panel
var has_Panel_opened: bool
func _ready() -> void:
	pass


func _on_pressed() -> void:
	if has_Panel_opened == false:
		LabelPan.visible = true
		has_Panel_opened = true
	elif has_Panel_opened == true:
		LabelPan.visible = false
		has_Panel_opened = false
	pass # Replace with function body.
