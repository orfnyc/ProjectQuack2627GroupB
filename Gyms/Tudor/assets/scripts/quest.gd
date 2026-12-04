class_name Quest


var tasks : Array = []
var quest_id : int = 0
var taskmaster : int = 0

func _init(new_tasks : Array, new_quest_id : int, new_taskmaster: int):
	tasks = new_tasks
	quest_id = new_quest_id
	taskmaster = new_taskmaster
	
func get_tasks() -> Array:
	return tasks
	
func get_gain_tasks() -> Array:
	var gain_tasks : Array = []
	for task in tasks:
		print("hi") # this should get all gain tasks, b
	
	return gain_tasks
	
func get_task(index : int) -> QuestTask:
	return tasks[index]
	
func get_quest_id() -> int:
	return quest_id
	
func get_taskmaster() -> int:
	return taskmaster
	
func _to_string():
	var format_string = "Tasks: %s\nQuest_ID: %s\nTaskmaster: %s\n"
	var actual_string = format_string % [tasks, quest_id, taskmaster]
	return actual_string

## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
