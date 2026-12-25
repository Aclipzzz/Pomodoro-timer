extends Button

@export var LabelPan: Panel
var has_Panel_opened: bool

var TitleText: String
var SubText: String

@export var TaskSave: Resource
@export  var Rich_Text: RichTextLabel

func _ready() -> void:
	#Global.MarkComplete.connect(self._TaskMarkedDown)
	Global.UpdatePosition.connect(_UpdatePos)
	Global.MarkComplete.connect(self._TaskMarkedDown)
	
	Rich_Text.text = TitleText


func _UpdatePos(wee: String):
	Global.has_Panel_opened == false
	pass

func _TaskMarkedDown(completed_title: String):
	print(completed_title)
	if completed_title == Rich_Text.text:
		print("getting slimed: ", Rich_Text.text)
		queue_free()
	pass

func _on_pressed() -> void:
	LabelPan = get_tree().get_first_node_in_group("TaskPanel")
	var Task_Descrip = LabelPan.get_node("TODO_Text_Explain")
	var Task_Title = LabelPan.get_node("TODO_Text_TITLE")
	Task_Descrip.text = SubText
	Task_Title.text =TitleText
	#print(we.text)
	if Global.has_Panel_opened == false:
		LabelPan.visible = true
		Global.has_Panel_opened = true
	elif has_Panel_opened == true:
		LabelPan.visible = false
		Global.has_Panel_opened = false
	pass # Replace with function body.
