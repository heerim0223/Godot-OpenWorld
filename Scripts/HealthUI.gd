extends Control
class_name HealthUI

const HEART_FULL := preload("res://Assets/UI/HeartFull.tres")
const HEART_HALF := preload("res://Assets/UI/HeartHalf.tres")
const HEART_EMPTY := preload("res://Assets/UI/HeartEmpty.tres")

@onready var container: HBoxContainer = $HBoxContainer

var heart_nodes: Array = []

func _ready() -> void:
	PlayerStats.health_changed.connect(_refresh)
	_build_hearts()
	_refresh()

func _build_hearts() -> void:
	for i in range(PlayerStats.MAX_HEARTS):
		var tex := TextureRect.new()
		tex.custom_minimum_size = Vector2(36, 32)
		tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		container.add_child(tex)
		heart_nodes.append(tex)

func _refresh() -> void:
	for i in range(PlayerStats.MAX_HEARTS):
		var state: int = PlayerStats.get_heart_state(i)
		match state:
			2:
				heart_nodes[i].texture = HEART_FULL
			1:
				heart_nodes[i].texture = HEART_HALF
			_:
				heart_nodes[i].texture = HEART_EMPTY
