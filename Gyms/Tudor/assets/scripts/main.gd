extends Node2D

var quests : Array = []
var json_dict : Dictionary
# @onready var ongoing_quest_label : Label = $OngoingQuests


# QUESTS ARE EACH AN INSTANCE OF THE Quest CLASS
# EACH QUEST HAS 3 VARIABLES
# "TASKS" - AN ARRAY OF INSTANCES OF THE QuestTask CLASS
# "QUEST_ID" - A UNIQUE ID FOR THE SPECIFIC QUEST (ALLOWS FOR QUESTS TO REQUIRE OTHER QUESTS)
# "TASKMASTER" - THE INSTANCE ID OF THE NPC THAT GAVE THE QUEST

# reminder: quests should probably have unique finish dialogue in the json (also maybe unique descriptions for when they show up in ui?)
# maybe when we give npcs dialogue we have a unique control character that signifies giving a new quest?

# TASKS ARE EACH AN INSTANCE OF THE QuestTask CLASS
# EACH TASK HAS 4 VARIABLES
# "ACTION_TYPE" - THE ID OF THE TYPE OF ACTION THAT THE TASK REQUIRES (IE: ID 3 = GAIN MULT, ID 0 COULD BE "OBTAIN ITEM" ETC ETC)
# "RESOURCE" -  THE ID OF THE RESOURCE THAT THE TASK REQUIRES
# "VALUE" - THE AMOUNT OF THE RESOURCE THAT THE TASK REQUIRES
# "TYPE" - WHETHER OR NOT THE TASK IS A "GAIN" OR "HAVE" TASK
# "GAIN" TASKS ARE HANDLED IN MAIN (REQUIRES THE PLAYER TO GAIN A CERTAIN RESOURCE, DOESN'T DECREASE IF THEY SPEND IT)
# "HAVE" TASKS ARE HANDLED IN THE NPCS (REQUIRES THE PLAYER TO HAVE A CERTAIN RESOURCE WHEN TALKING TO THE NPC, DOES DECREASE IF THEY SPEND IT)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("JSON DICT: ", json_dict)
	load_json_file()
	print("JSON DICT AFTER: ", json_dict)
	assign_quests()
	
	pass # Replace with function body.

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

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#var quest_str = ""
	#for quest in quests:
		#quest_str += quest._to_string()
	#ongoing_quest_label.text = quest_str
	#
	#var camera_pos = $Player.position
	#var new_pos = Vector2(camera_pos.x - 286, camera_pos.y - 270)
	#ongoing_quest_label.set_position(new_pos)
	#print(ongoing_quest_label.text)
	pass

func _on_npc_quest_released(quest: Variant) -> void:
	if quest not in  quests:
		quests.append(quest)
	print("QUEST RELEASED: ", quest)


func _on_player_action_completed(action: Variant) -> void:
	
	for quest in quests:
		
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
		
	pass # Replace with function body.


func _on_npc_quest_finished(quest_id: Variant) -> void:
	for i in range(0, quests.size()):
		var quest = quests[i]
		if quest["quest_id"] == quest_id:
			quests.remove_at(i)
			
	pass # Replace with function body.
