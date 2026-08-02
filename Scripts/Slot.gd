extends PanelContainer
class_name Slot

## 이 슬롯을 클릭했을 때 (사용/장착 로직은 상위에서 처리)
signal slot_clicked(index: int)

var item: Item = null
var quantity: int = 0
var slot_index: int = -1
var inventory_ui: Control = null  # InventoryUI에서 채워줌

@onready var icon: TextureRect = $Icon
@onready var count_label: Label = $Count

func set_slot(new_item: Item, new_quantity: int) -> void:
	item = new_item
	quantity = new_quantity
	icon.texture = item.icon
	icon.visible = true
	count_label.text = str(quantity) if quantity > 1 else ""

func clear_slot() -> void:
	item = null
	quantity = 0
	icon.texture = null
	icon.visible = false
	count_label.text = ""

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		slot_clicked.emit(slot_index)

# ---- 드래그 앤 드롭 (Godot Control 내장 기능) ----

func _get_drag_data(_at_position: Vector2) -> Variant:
	if item == null:
		return null
	var preview := TextureRect.new()
	preview.texture = icon.texture
	preview.custom_minimum_size = Vector2(32, 32)
	set_drag_preview(preview)
	return {"from_slot": slot_index}

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return typeof(data) == TYPE_DICTIONARY and data.has("from_slot")

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var from_index: int = data["from_slot"]
	if inventory_ui:
		inventory_ui.on_slot_drop(from_index, slot_index)
