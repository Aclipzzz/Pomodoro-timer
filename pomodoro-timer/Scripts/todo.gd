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
func _ready() -> void:
	if Card_Placement.get_child_count() == 0:
		#print("empty")
		for i in TaskSave.tasks:
			var details = TaskSave.tasks[i]
			_CreateDICTCard(i, details["Description"])
			print(i)

func _CreateCard():
	if Task_name.text.strip_edges() == "" || Task_Detail.text.strip_edges() == "":
		return
	var C_I = Card.instantiate()
	C_I.TitleText = Task_name.text
	C_I.SubText = Task_Detail.text
	C_I.position = Card_Placement.position
	Card_Placement.add_child(C_I)
	TaskSave._Add_task(Task_name.text, Task_Detail.text)
	print("wee")
	print(C_I)


func _CreateDICTCard(Var_title: String, Var_Description: String):
	print("making cards!" + Var_title + " " + Var_Description)
	var C_I = Card.instantiate()
	C_I.TitleText = Var_title
	C_I.SubText = Var_Description
	C_I.position = Card_Placement.position
	Card_Placement.add_child(C_I)




func _on_create_to_do_button_pressed() -> void:
	_CreateCard()
