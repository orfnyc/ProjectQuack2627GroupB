extends Area2D

@onready var dialogue = $Dialogue
@export var hello_dialogue: String = ""
@export var sell_dialogue: String = ""
@export var reject_dialogue: String = ""
@export var sell_cost: int = 0
@export var quests: Array[Array] = [[[0, 0, 0, 0]]]

signal quest_released(quest)
signal quest_finished(quest_id)
var quests_completed : int = 0
var initial_quests : int = 0
var quests_out : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogue.text = ""
	for quest in quests:
		quest.append(get_instance_id())
		initial_quests += 1
	print(quests)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var bodies = get_overlapping_bodies()
	for body in bodies:
		if body is CharacterBody2D:
			if quests_out == 0:
				quest_released.emit(quests[0])
				quests_out += 1
			if Input.is_action_just_pressed("ui_text_newline"):
				
				var tasks_completed : int = 0
				for task in quests[0]:
					if typeof(task) == TYPE_INT:
						if tasks_completed == quests[0].size() - 2:
							quest_completed(quests[0][quests[0].size() - 1])
							quests.pop_front()
						break
					else:
						if task[3] == 0: # is a gain task
							if task[2] <= 0: # amount of things have been gained
								tasks_completed += 1
						if task[3] == 1:
							print("this will be confirmed when inventory has been done")
				
				
				if body.mult >= sell_cost:
					dialogue.text = sell_dialogue
					body.mult -= sell_cost
				else:
					dialogue.text = reject_dialogue

func update_task(task_index : int, value : int, quest_id : int):
	for quest in quests:
		if quest[1] != quest_id:
			continue
		else:
			quest[task_index][2] -= value
	

func quest_completed(quest_id : int):
	quests_completed += 1
	quests_out -= 1
	if quests_completed == initial_quests:
		hello_dialogue = "you finished my quests!"
	quest_finished.emit(quest_id)
	
	

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("hi")
		dialogue.text = hello_dialogue

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("bye")
		dialogue.text = ""
