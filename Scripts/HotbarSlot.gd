extends Slot
class_name HotbarSlot

## 인스펙터에서 연결: 평상시 / 선택됐을 때 배경 텍스처
@export var normal_texture: Texture2D
@export var selected_texture: Texture2D

@onready var background: TextureRect = $Background

func set_selected(is_selected: bool) -> void:
	if is_selected and selected_texture:
		background.texture = selected_texture
	else:
		background.texture = normal_texture
