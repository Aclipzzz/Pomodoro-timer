extends Resource
class_name Session_Saver

const SAVE_PATH = "res://Resources/SessionSaver.tres"

@export var HighestSession: int


func SaveSession(CurrentSession:int):
	SaveTask()
	if CurrentSession > HighestSession:
		HighestSession = CurrentSession 
		SaveTask()
		#print("Saved!")


func Load() -> int:
	return HighestSession

func SaveTask():
	ResourceSaver.save(self, SAVE_PATH)
	print("Saved!")
