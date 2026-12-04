extends Node2D

var quests : Array = []
var json_dict : Dictionary
# IF THE FIRST LINE BELOW HERE IS "QUESTS ARE EACH AN ARRAY OF ARRAYS OF 3 ITEMS" IT'S OUTDATED. THEY'RE NOW OBJECTS AND I DIDN'T GET AROUND TO CHANGING THE EXPLANATION YET

# QUESTS ARE EACH AN ARRAY OF ARRAYS OF 3 ITEMS
# [[X, Y, Z, A], ID]
# X = THE TASK ID; IE: 0 IS PICKING UP AN ITEM, 1 IS DOING AN ACTION, 2 IS TRAVELLING DISTANCE
# Y = THE ID OF THE THING DONE; IE: IF APPLE HAS ID 1, AND YOU COLLECT AN APPLE, Y = 1; IF TREE HAS ID 2 AND YOU CHOP DOWN TREE, Y = 2, ETC
# Z = THE AMOUNT OF THING DONE; IF YOU NEED 7 APPLES, Z = 7
# A = 0 or 1, REPRESENTS IF IT'S A "GAIN" TASK (0) OR A "HAVE" TASK (1)
# ID = THE ID OF THE NPC THAT GAVE THE QUEST
# EACH ARRAY OF [X, Y, Z] IS A "TASK"
# "GAIN" TASKS ARE HANDLED IN MAIN
# "HAVE" TASKS ARE HANDLED IN THE NPCS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#const NPC_DATA_PATH = "res://Gyms/Tudor/assets/data/npc_info.csv"
	#var npc_data_string = FileAccess.get_file_as_string(NPC_DATA_PATH) #NPC_DATA_FILE.get_as_text()
	#npc_data_string.remove_chars("\r")
	#
	#var line_array = npc_data_string.split("\n")
	#var val_array : Array[Array]
	#
	#for line in line_array:
		#val_array.append(line.split(","))
	#
	#print(val_array)
	print("JSON DICT: ", json_dict)
	load_json_file()
	print("JSON DICT AFTER: ", json_dict)
	assign_quests()
	
	pass # Replace with function body.

func assign_quests() -> void:
	for npc in json_dict:
		var npc_data = json_dict[npc]
		for quest in npc_data["quests"]:
			var task_array : Array
			for task in quest["tasks"]:
				assert(task.size() == 4, "Tasks need 4 components")
				task_array.append(QuestTask.new(task[0], task[1], task[2], task[3]))
			var taskmaster = instance_from_id(quest["taskmaster_id"])
			taskmaster.add_quest(task_array, quest["quest_id"], quest["taskmaster_id"])
			
				
		pass

func load_json_file() -> void:
	var json_str = FileAccess.get_file_as_string("res://Gyms/Tudor/assets/data/npc_info.json")
	json_str.remove_chars("\r")
	var json = JSON.new()
	json.parse(json_str)
	json_dict = json.data
	
	for npc in json_dict:
		var npc_data = json_dict[npc]
		var npc_node = get_node("NPCs/" + npc)
		var true_taskmaster_id = npc_node.get_instance_id()
		print(npc_data["quests"])
		for quest in npc_data["quests"]:
			quest["taskmaster_id"] = true_taskmaster_id
		
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if Engine.get_frames_drawn() % 144 > 142 or Engine.get_frames_drawn() % 144 < 2: <- test print statement
		#print(quests)
	pass

func _on_npc_quest_released(quest: Variant) -> void:
	if quest not in  quests:
		quests.append(quest)
	print("QUEST RELEASED: ", quest)


func _on_player_action_completed(action: Variant) -> void:
	
	for quest in quests:
		
		# var tasks_finished = 0
		var taskmaster_id : int = quest.get_taskmaster()
		var taskmaster = instance_from_id(taskmaster_id) # gets id of the npc that sent the task
		
		var task_index : int = 0
		for task in quest.get_tasks():
			if task.get_action_type() == action[0]: # if same type of task
				if task.get_resource() == action[1] and task.get_type() == 0: # if same type of requirement and a GAIN task
					task.decrease_value(action[2]) # subtracts amount of action from amount of task 
				if task.get_value() <= 0: # if task finished
					taskmaster.update_task(task_index, action[2], quest["quest_id"])
						
						
			task_index += 1
		#if tasks_finished == quest.size() - 1: # if all tasks in quest are finished
			
			#taskmaster.quest_completed() # task completed
		
	pass # Replace with function body.


func _on_npc_quest_finished(quest_id: Variant) -> void:
	print("ESHTIUE")
	for i in range(0, quests.size()):
		var quest = quests[i]
		if quest["quest_id"] == quest_id:
			quests.remove_at(i)
			
	pass # Replace with function body.
