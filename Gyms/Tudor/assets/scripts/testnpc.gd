extends Area2D

@onready var dialogue = $Dialogue
@export var hello_dialogue: String = ""
@export var sell_dialogue: String = ""
@export var reject_dialogue: String = ""
@export var sell_cost: int = 0

signal quest_released(quest)
signal quest_finished(quest_id)
var quests_completed : int = 0
var initial_quests : int = 0
var quests_out : int = 0
var quests: Array[Quest]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogue.text = ""
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var bodies = get_overlapping_bodies()
	for body in bodies:
		if body is CharacterBody2D:
			if quests_out == 0:
				if quests.size() != 0:
					quest_released.emit(quests[0])
					quests_out += 1
			if Input.is_action_just_pressed("ui_text_newline"):
				var are_tasks_completed : bool = false
				if quests_out > 0:
					var tasks_completed : int = 0
					for task in quests[0].get_tasks():
						if task.get_type() == 0: # is a gain task
							if task.get_value() <= 0: # amount of things have been gained
								tasks_completed += 1
						if task.get_type() == 1:
							print("this will be confirmed when inventory has been done")
					if tasks_completed == quests[0].get_tasks().size():
						are_tasks_completed = true
						print("taskscompleted?")
						quest_completed(quests[0].get_quest_id())
						quests.pop_front()
						
					
				
				if not are_tasks_completed:
					if body.mult >= sell_cost:
						dialogue.text = sell_dialogue
						body.mult -= sell_cost
					else:
						dialogue.text = reject_dialogue

func update_task(task_index : int, value : int, quest_id : int):
	for quest in quests:
		if quest["quest_id"] != quest_id:
			continue
		else:
			quest.get_task(task_index).decrease_value(value)
	

func quest_completed(quest_id : int):
	quests_completed += 1
	quests_out -= 1
	if quests.size() == 1:
		hello_dialogue = "you finished my quests!"
		print("I FINISHED THEM OMH")
	quest_finished.emit(quest_id)

func add_quest(new_tasks : Array, new_quest_id : int, new_taskmaster: int) -> void:
	var new_quest = Quest.new(new_tasks, new_quest_id, new_taskmaster)
	quests.append(new_quest)
	print("NEW QUEST ADDED: ", quests)
	print("NEW QUEST:\n", new_quest)
	pass

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("hi")
		dialogue.text = hello_dialogue

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("bye")
		dialogue.text = ""
