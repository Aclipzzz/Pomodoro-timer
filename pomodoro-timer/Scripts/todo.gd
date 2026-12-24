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
	pass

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

func _on_create_to_do_button_pressed() -> void:
	_CreateCard()
