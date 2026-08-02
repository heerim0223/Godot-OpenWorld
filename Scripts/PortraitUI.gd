extends TextureRect
class_name PortraitUI

const IDLE_TEX := preload("res://Assets/UI/PortraitFace.tres")
const BLINK_TEX := preload("res://Assets/UI/PortraitBlink.tres")

func _ready() -> void:
	texture = IDLE_TEX
	_start_bounce()
	_schedule_blink()

## 위아래로 살짝 까딱이는 "숨쉬는" 느낌의 애니메이션
func _start_bounce() -> void:
	var base_y := position.y
	var tween := create_tween().set_loops()
	tween.tween_property(self, "position:y", base_y - 3.0, 0.6)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position:y", base_y, 0.6)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

## 2~4초마다 한 번씩 눈을 깜빡임
func _schedule_blink() -> void:
	var t := get_tree().create_timer(randf_range(2.0, 4.0))
	t.timeout.connect(_do_blink)

func _do_blink() -> void:
	texture = BLINK_TEX
	await get_tree().create_timer(0.12).timeout
	texture = IDLE_TEX
	_schedule_blink()
