extends Node2D


@onready var player: CharacterBody2D = $PlayerOct29
@onready var top_right: Node2D = $LevelBounds/TopRight
@onready var bottom_left: Node2D = $LevelBounds/BottomLeft
@onready var object_factory: ObjectFactory = $ObjectFactory

func _ready() -> void:
	set_level_bounds()
	player.jumped.connect(do_something)
	object_factory.create_object(ObjectFactory.ObjectTypes.RED, Vector2(150, 600))

func set_level_bounds():
	player.set_camera_bounds(Vector2i(top_right.position), Vector2i(bottom_left.position))

func do_something(number: int):
	print(number)
	print("did something")
