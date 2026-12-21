extends TextEdit


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_left"):
		self.text = "weee"
