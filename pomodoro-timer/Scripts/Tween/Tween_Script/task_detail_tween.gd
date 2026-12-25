extends Node

enum AnimationMode {
	SCALE,
	HOVER,
}

@export var animation_mode: AnimationMode = AnimationMode.SCALE
@export var scale_on_hover: Vector2 = Vector2(1.08, 1.08)
@export var hover_offset: Vector2 = Vector2(12.0, 0.0)
@export var animation_duration: float = 0.25

var tween: Tween
var control_parent: Control
var base_position: Vector2

func _ready() -> void:
	var parent = get_parent()
	if not parent is Control:
		var parent_name: String = parent.name if parent != null else "null"
		print(name + " is a child of " + parent_name + " which is not a UI element!")
		return

	control_parent = parent

	# Automatically update base_position whenever the VBoxContainer re-sorts items
	var container = control_parent.get_parent()
	if container is Container:
		container.sort_children.connect(_on_container_sorted)

	await get_tree().process_frame
	_sync_layout()

	control_parent.mouse_entered.connect(_on_mouse_entered)
	control_parent.mouse_exited.connect(_on_mouse_exited)

func _on_container_sorted() -> void:
	# Wait 1 frame so the container finishes assigning the new position
	await get_tree().process_frame
	if is_instance_valid(control_parent):
		_sync_layout()

func _sync_layout() -> void:
	if tween:
		tween.kill()
	base_position = control_parent.position
	control_parent.pivot_offset = control_parent.size / 2.0

func _on_mouse_entered() -> void:
	control_parent.pivot_offset = control_parent.size / 2.0
	match animation_mode:
		AnimationMode.SCALE:
			_scale_up()
		AnimationMode.HOVER:
			_hover_on()

func _on_mouse_exited() -> void:
	match animation_mode:
		AnimationMode.SCALE:
			_scale_down()
		AnimationMode.HOVER:
			_hover_off()

func _scale_up() -> void:
	_reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(control_parent, "scale", scale_on_hover, animation_duration)

func _scale_down() -> void:
	_reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(control_parent, "scale", Vector2.ONE, animation_duration)

func _hover_on() -> void:
	_reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(control_parent, "position", base_position + hover_offset, animation_duration)

func _hover_off() -> void:
	_reset_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(control_parent, "position", base_position, animation_duration)

func _reset_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()
