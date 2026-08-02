extends Control
class_name InventoryUI

## 인스펙터에서 연결: Slot.tscn을 만들어서 지정
@export var slot_scene: PackedScene

@onready var grid: GridContainer = $Panel/GridContainer

var slot_nodes: Array = []

func _ready() -> void:
	Inventory.inventory_changed.connect(_refresh)
	_build_slots()
	_refresh()
	visible = false  # 시작할 때는 창이 닫혀있음

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_inventory"):
		print("토글 입력 감지됨! 현재 visible = ", visible)
		visible = not visible
		get_viewport().set_input_as_handled()

func _build_slots() -> void:
	for i in range(Inventory.SLOT_COUNT):
		var slot_node: Slot = slot_scene.instantiate()
		slot_node.slot_index = i
		slot_node.inventory_ui = self
		slot_node.slot_clicked.connect(_on_slot_clicked)
		grid.add_child(slot_node)
		slot_nodes.append(slot_node)

func _refresh() -> void:
	for i in range(Inventory.slots.size()):
		var data = Inventory.slots[i]
		var node: Slot = slot_nodes[i]
		if data == null:
			node.clear_slot()
		else:
			node.set_slot(data.item, data.quantity)

func _on_slot_clicked(index: int) -> void:
	# 예: 더블클릭으로 장비 착용, 우클릭으로 버리기 등은 여기서 분기
	print("슬롯 클릭됨: ", index)

func on_slot_drop(from_index: int, to_index: int) -> void:
	Inventory.move_item(from_index, to_index)
