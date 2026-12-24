extends Node


var tween: Tween
var control_parent: Control


func _ready() -> void:
	var parent = get_parent()
	if not parent is Control:
		print("your cooked")
		return
	#control_parent.pressed.connect(_ScaleUP)
	
	control_parent = parent
	pass

func _ScaleUP():
	pass
	

func _Reset_Tween():
	if tween:
		tween.kill()
	tween = create_tween()
