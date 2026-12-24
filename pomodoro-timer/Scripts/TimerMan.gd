extends Control

@onready var Counter = $Control/Timer
var current_M: int
var current_S: int

var Has_started = false
var Is_Paused: bool
var ScoreCounter = 0
@export var current_Session: RichTextLabel #= $Control/HighSessionRecord/HighScore_Session_main_txt.text
@export var Highest_Session: RichTextLabel# = $Control/CenterContainer/VBoxContainer/CurrentSessionRow/Current_Session_main_txt.text

@export var HighSessionSave: Resource 


@export var motivation: RichTextLabel

@export var Current_Time: RichTextLabel

var Is_on_ToDo = false


@export var Custom_Time_WARNING: RichTextLabel

@export var Under_five_Sec_Remaining:AudioStreamPlayer
@export var Timer_Over:AudioStreamPlayer
@export var has_Played:bool

func _ready() -> void:
	motivation.text = str(Global.Random_Motivation.pick_random())
	#for i in Global.Random_Motivation:
	#	motivation.text = str(Global.Random_Motivation.pick_random())
	Highest_Session.text = str(HighSessionSave.Load())
	LoadNewSessionScore()
	
	Global.CreateCustomTime.connect(self._CustomTime)
	#get_tree().root.transparent_bg =  true

func _on_timer_timeout() -> void:
	ScoreCounter += 1
	#print(ScoreCounter)
	current_Session.text = str(ScoreCounter)
	SaveNewSessionScore()
	HighSessionSave.SaveSession(ScoreCounter)
	motivation.text = str(Global.Random_Motivation.pick_random())
	pass # Replace with function body.

func _process(delta: float) -> void:
	if Has_started == false:
		Current_Time.text = "%02d:%02d" % [current_M,current_S]
	else:
		Current_Time.visible = true
		Current_Time.text = "%02d:%02d" % [current_M,current_S]
		current_M = int(Counter.time_left / 60)
		current_S = int(Counter.time_left - current_M * 60)
		if Counter.time_left <= 5 && has_Played == false:
			if Counter.time_left <= 1 && has_Played == false:
				has_Played = true
				Timer_Over.play()
				return
			if not Under_five_Sec_Remaining.playing:
				Under_five_Sec_Remaining.play()





func _on_start_timer_pressed() -> void:
	if $Control/Time_Selection_Section.visible == false:
		$Control/Time_Selection_Section.visible = true
		$Control/"Start_Timer_Section/Start Timer".text = "close menu"
	else:
		$Control/Time_Selection_Section.visible = false
		$Control/"Start_Timer_Section/Start Timer".text = "Open menu"
		
	pass # Replace with function body.


func _on_ten_minutes_pressed() -> void:
	StartCountdown(600)
	pass # Replace with function body.

func StartCountdown(time_Amount: int):
	Has_started = true
	Counter.start(time_Amount)
	#$Current_Time.text = "%02d:%02d" % [current_M,current_S]


func _on_pause_time_toggled(toggled_on: bool) -> void:
	Counter.paused = toggled_on
	pass # Replace with function body.


func _on_twenty_minutes_pressed() -> void:
	StartCountdown(1200)
	pass # Replace with function body.


func _CustomTime(CustomTime_M: int, CustomTime_S:int):
	var Min_to_seconds = CustomTime_M * 60
	var total_time = Min_to_seconds + CustomTime_S +1
	StartCountdown(total_time)
	has_Played = false


func _on_custom_time_pressed() -> void:
	$Control/Customize_TimePanel.visible = true
	Custom_Time_WARNING.visible = false
	pass # Replace with function body.
	
	
func SaveNewSessionScore():
	#var score = SaveManager.load_score()
	#if int(current_Session.text) > int(Highest_Session.text):
	#	HighSessionSave.SaveSession(int(current_Session.text))
	#	Highest_Session.text = current_Session.text
	#else:
	#	print("Not yourhighest")
	print(current_Session.text)
	HighSessionSave.SaveSession(int(current_Session.text))
	
	print("saved the following:" + str(HighSessionSave.Load())) 
	
	#print("score: " + str(score))

func LoadNewSessionScore():
	Highest_Session.text = str(HighSessionSave.Load())
	pass


func _on_todo_nav_pressed() -> void:
	if Is_on_ToDo == false:
		$PomodoroTimer.enabled = false
		$"To-Do".enabled = true
		Is_on_ToDo = true
	else:
		$PomodoroTimer.enabled = true
		$"To-Do".enabled = false
		Is_on_ToDo = false
	pass # Replace with function body.


func _on_task_name_focus_entered() -> void:
	print("focus")
	pass # Replace with function body.
