extends Resource
class_name Task_Info


const SAVE_PATH = "res://Resources/TaskINFO.tres"
@export var tasks = {
 #"title": {"Description": "bla bla bla bla", "done":false}
}


func _Add_task(title: String, Description: String, Is_Done:bool) -> void:
	if title.strip_edges() == "":
		return
	
	tasks[title] = {
		"Description": Description,
		"done": Is_Done
	}
	SaveTask()
	pass

func SaveTask():
	ResourceSaver.save(self, SAVE_PATH)
	print("Saved!")

func _Remove_Task(Title: String):
	if Title.strip_edges() == "":
		return
	if tasks.has(Title):
		tasks.erase(Title)
		SaveTask()
		print("removed text")
		Global.has_Panel_opened = false
	else:
		print("no tasks found")
	pass
