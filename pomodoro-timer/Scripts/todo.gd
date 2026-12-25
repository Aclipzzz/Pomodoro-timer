extends Panel


#how it will work:
#The user inputs and presses Done
#The UI_Nav creates a new card.
#The card is a child of UI_Nav

@export var Card: PackedScene
@export var Card_Placement: VBoxContainer
@export var Task_name:TextEdit
@export var Task_Detail:TextEdit
@export var TaskSave: Resource


@export var TitleText: RichTextLabel


@export var Task_Detail_Panel: Panel

func _process(delta: float) -> void:
	pass

func _ready() -> void:
	if Card_Placement.get_child_count() == 0:
		#print("empty")
		for i in TaskSave.tasks:
			var details = TaskSave.tasks[i]
			_CreateDICTCard(i, details["Description"])
			#print(i)
#	Global.MarkComplete.connect(self._TaskMarkedDown)

func _CreateCard():
	if Task_name.text.strip_edges() == "" || Task_Detail.text.strip_edges() == "":
		return
	for TextChild in Card_Placement.get_children():
		for TaskDet in TaskSave.tasks:
			if Task_name.text == TaskDet:
				Task_name.clear()
				Task_name.placeholder_text = "Already Exists!"
				return
				#find_child(str(TextChild)).visible = false
				#Global.SlimeMarkedTask.emit(str(TextChild.text))
				
	var C_I = Card.instantiate()
	C_I.TitleText = Task_name.text
	C_I.SubText = Task_Detail.text
	C_I.position = Card_Placement.position
	TaskSave._Add_task(Task_name.text, Task_Detail.text, false)
	Card_Placement.add_child(C_I)
	#print("wee")
	Task_name.clear()
	Task_Detail.clear()
	#print(C_I)


func _CreateDICTCard(Var_title: String, Var_Description: String):
	#print("making cards!" + Var_title + " " + Var_Description)
	var C_I = Card.instantiate()
	C_I.TitleText = Var_title
	C_I.SubText = Var_Description
	C_I.position = Card_Placement.position
	Card_Placement.add_child(C_I)

func _TaskMarkedDown():
	for TextChild in Card_Placement.get_children():
		for TaskDet in TaskSave.tasks:
			if TextChild.text == TaskDet:
				#find_child(str(TextChild)).visible = false
				Global.SlimeMarkedTask.emit(str(TextChild.text))
	pass


func _on_create_to_do_button_pressed() -> void:
	_CreateCard()
	Global.UpdatePosition.emit()


func _on_mark_as_complete_task_pressed() -> void:
	#print(Task_name.text)
	Global.UpdatePosition.emit()
	Global.MarkComplete.emit(TitleText.text)
	TaskSave._Remove_Task(TitleText.text)
	Task_Detail_Panel.visible = false
	#print("sent")
	pass # Replace with function body.


func _on_task_name_focus_entered() -> void:
	Task_name.placeholder_text = "task title"
	pass # Replace with function body.
