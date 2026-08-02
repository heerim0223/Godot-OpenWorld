extends Node

signal health_changed
signal coins_changed

const MAX_HEARTS := 3
const HALF_STEPS_PER_HEART := 2  # 하트 1개 = 2단계 (가득/반)

## 0 ~ MAX_HEARTS * HALF_STEPS_PER_HEART 사이 값
var current_health: int = MAX_HEARTS * HALF_STEPS_PER_HEART

var coins: int = 100

## 하트 인덱스(0부터)의 상태: 2=가득참, 1=반참, 0=빈하트
func get_heart_state(heart_index: int) -> int:
	var remaining: int = current_health - heart_index * HALF_STEPS_PER_HEART
	return clamp(remaining, 0, HALF_STEPS_PER_HEART)

func take_damage(half_hearts: int = 1) -> void:
	current_health = clamp(current_health - half_hearts, 0, MAX_HEARTS * HALF_STEPS_PER_HEART)
	health_changed.emit()

func heal(half_hearts: int = 1) -> void:
	current_health = clamp(current_health + half_hearts, 0, MAX_HEARTS * HALF_STEPS_PER_HEART)
	health_changed.emit()

func add_coins(amount: int) -> void:
	coins += amount
	coins_changed.emit()

func spend_coins(amount: int) -> bool:
	if coins < amount:
		return false
	coins -= amount
	coins_changed.emit()
	return true
