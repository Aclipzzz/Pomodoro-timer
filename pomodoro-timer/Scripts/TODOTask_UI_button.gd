extends Button

@export var LabelPan: Panel
var has_Panel_opened: bool

var TitleText: String
var SubText: String
func _ready() -> void:
	text = TitleText


func _on_pressed() -> void:
	LabelPan = get_tree().get_first_node_in_group("TaskPanel")
	var we = LabelPan.get_node("TODO_Text_Explain")
	we.text = SubText
	print(we.text)
	if has_Panel_opened == false:
		LabelPan.visible = true
		has_Panel_opened = true
	elif has_Panel_opened == true:
		LabelPan.visible = false
		has_Panel_opened = false
	pass # Replace with function body.
