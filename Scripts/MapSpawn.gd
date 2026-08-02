extends Node2D

## 사다리 등을 통해 이 맵으로 들어왔을 때, SceneTransition에 예약된 위치가 있으면
## 그 자리에 플레이어를 이동시킨다. 각 맵(DungeonMap1, DungeonMap2 ...)의 루트 노드에 붙인다.

@onready var player: CharacterBody2D = $Player


func _ready() -> void:
	if SceneTransition.has_pending_spawn:
		player.global_position = SceneTransition.consume_spawn()
