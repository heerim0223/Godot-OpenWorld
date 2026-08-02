extends Control
class_name Hotbar

const HOTBAR_SIZE := 9

## 인스펙터에서 연결: HotbarSlot.tscn을 지정
@export var slot_scene: PackedScene

@onready var hbox: HBoxContainer = $Panel/Margin/HBoxContainer

var slot_nodes: Array = []
var selected_index: int = 0

func _ready() -> void:
	Inventory.inventory_changed.connect(_refresh)
	_build_slots()
	_refresh()
	_update_selection()

func _build_slots() -> void:
	for i in range(HOTBAR_SIZE):
		var slot_node: HotbarSlot = slot_scene.instantiate()
		slot_node.slot_index = i
		slot_node.inventory_ui = self
		slot_node.slot_clicked.connect(_on_slot_clicked)
		hbox.add_child(slot_node)
		slot_nodes.append(slot_node)

func _refresh() -> void:
	for i in range(HOTBAR_SIZE):
		var data = Inventory.slots[i] if i < Inventory.slots.size() else null
		var node: HotbarSlot = slot_nodes[i]
		if data == null:
			node.clear_slot()
		else:
			node.set_slot(data.item, data.quantity)

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode >= KEY_1 and event.keycode <= KEY_9:
			select_slot(event.keycode - KEY_1)
			get_viewport().set_input_as_handled()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			select_slot((selected_index - 1 + HOTBAR_SIZE) % HOTBAR_SIZE)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			select_slot((selected_index + 1) % HOTBAR_SIZE)

func select_slot(index: int) -> void:
	selected_index = index
	_update_selection()

func _update_selection() -> void:
	for i in range(slot_nodes.size()):
		slot_nodes[i].set_selected(i == selected_index)

func _on_slot_clicked(index: int) -> void:
	select_slot(index)

## Slot.gd의 드래그 앤 드롭이 호출함
func on_slot_drop(from_index: int, to_index: int) -> void:
	Inventory.move_item(from_index, to_index)

## 현재 선택된 아이템 (플레이어 로직에서 사용 가능)
func get_selected_item() -> Item:
	var data = Inventory.slots[selected_index] if selected_index < Inventory.slots.size() else null
	return data.item if data else null
