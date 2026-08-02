extends CharacterBody2D

## 이동 속도 (px/sec)
@export var speed: float = 200.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

## 마지막으로 바라본 방향 ("Front" / "Back" / "Left" / "Right")
## 정지 상태에서 어떤 Floating 애니메이션을 재생할지 결정하는 데 쓰인다
var last_direction: String = "Front"

func _ready() -> void:
	add_to_group("player")
	print("[Player] _ready 호출됨 - 스크립트가 정상적으로 붙어있습니다")

## 창이 포커스를 잃으면(Alt+Tab 등) 눌려있던 키가 "뗌" 이벤트를 못 받아
## 계속 눌린 상태로 남는 경우가 있어서, 강제로 정지시켜준다
func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		velocity = Vector2.ZERO

func _physics_process(_delta: float) -> void:
	var input_vector := _get_input_vector()
	print("[Player] input_vector = ", input_vector)
	velocity = input_vector * speed
	move_and_slide()
	_update_animation(input_vector)

## 입력을 -1~1 범위의 방향 벡터로 변환 (대각선 이동 시에도 속도가 일정하도록 정규화)
func _get_input_vector() -> Vector2:
	# front = 아래쪽(정면), back = 위쪽(뒷모습)
	var input_vector := Input.get_vector("move_left", "move_right", "move_back", "move_front")
	return input_vector

## 이동 방향에 맞춰 걷기 애니메이션을 갱신하고,
## 멈춰있을 때는 재생하지 않고 각 방향의 첫 프레임(가만히 있는 모습)으로 고정한다
func _update_animation(input_vector: Vector2) -> void:
	if input_vector == Vector2.ZERO:
		sprite.animation = "Move" + last_direction
		sprite.stop()  # stop()은 프레임을 0번으로 되돌리고 재생을 멈춘다
		return
	# 좌우 입력이 상하 입력보다 크면 좌우 방향을 우선한다
	if abs(input_vector.x) > abs(input_vector.y):
		last_direction = "Right" if input_vector.x > 0 else "Left"
	else:
		last_direction = "Back" if input_vector.y < 0 else "Front"
	sprite.play("Move" + last_direction)
