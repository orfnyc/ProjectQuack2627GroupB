class_name QuestTask

var action_type : int = 0
var resource : int = 0
var value : float = 0
var type : int = 0

func _init(new_action_type : int, new_resource : int, new_value : int, new_type : int):
	action_type = new_action_type
	resource = new_resource
	value = new_value
	type = new_type
	
func array_to_task(task_array : Array) -> QuestTask:
	var temp_task = QuestTask.new(task_array[0], task_array[1], task_array[2], task_array[3])
	return temp_task
	
	
func get_action_type() -> int:
	return action_type
	
func get_resource() -> int:
	return resource
	
func get_value() -> float:
	return value
	
func decrease_value(increment) -> float:
	value -= increment
	return value
	
func get_type() -> int:
	return type
	
func is_gain() -> bool:
	return type == 0
	
func is_have() -> bool:
	return type == 0

func _to_string():
	var format_string = "Action Type: %s\nResource: %s\nValue: %s\nTask Type: %s"
	var actual_string = format_string % [action_type, resource, value, type]
	return actual_string
