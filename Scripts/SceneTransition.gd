extends Node

## 사다리 등으로 씬을 전환할 때, 다음 씬에서 플레이어가 나타날 위치를 잠깐 들고 있는 싱글톤.
## Project Settings > Autoload에 "SceneTransition" 이름으로 등록해서 사용한다.

var next_spawn_position: Vector2 = Vector2.ZERO
var has_pending_spawn: bool = false


## 씬 전환 전에 호출: 다음 씬에서 플레이어가 나타날 위치를 예약한다
func request_spawn(spawn_position: Vector2) -> void:
	next_spawn_position = spawn_position
	has_pending_spawn = true


## 새 씬의 _ready()에서 호출: 예약된 위치가 있으면 반환하고 예약을 소비(초기화)한다
func consume_spawn() -> Vector2:
	has_pending_spawn = false
	return next_spawn_position
