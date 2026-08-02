extends Sprite2D

## 이 사다리를 타면 이동할 목적지 씬 경로. 사다리 인스턴스마다 인스펙터에서 다르게 지정한다.
## (비워두면 상호작용이 동작하지 않는 장식용 사다리가 된다)
## PackedScene을 직접 export하면 두 맵이 서로를 참조할 때 순환 참조로 로드 에러가 나므로
## 문자열 경로로 들고 있다가 필요할 때만 change_scene_to_file로 불러온다.
@export_file("*.tscn") var target_scene_path: String = ""

## 목적지 씬에서 플레이어가 나타날 위치
@export var target_spawn_position: Vector2

@onready var area: Area2D = $Area2D

var player_in_range: Node2D = null


func _ready() -> void:
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = body


func _on_body_exited(body: Node2D) -> void:
	if body == player_in_range:
		player_in_range = null


func _unhandled_input(event: InputEvent) -> void:
	if player_in_range == null or target_scene_path.is_empty():
		return
	if event.is_action_pressed("interact"):
		SceneTransition.request_spawn(target_spawn_position)
		get_tree().change_scene_to_file(target_scene_path)
