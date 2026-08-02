extends Node

## 인벤토리 내용이 바뀔 때마다 발생 (UI가 이 신호를 듣고 화면을 새로 그림)
signal inventory_changed

const SLOT_COUNT := 30

## 슬롯 하나 = { "item": Item, "quantity": int } 또는 비어있으면 null
var slots: Array = []

func _ready() -> void:
	slots.resize(SLOT_COUNT)

## 아이템을 넣는다. 다 못 넣으면 못 넣은 개수를 반환한다 (0이면 전부 성공)
func add_item(item: Item, amount: int = 1) -> int:
	var remaining := amount

	# 1) 같은 아이템이 이미 있는 슬롯부터 채운다 (스택 가능한 경우)
	if item.max_stack > 1:
		for i in range(slots.size()):
			var slot = slots[i]
			if slot != null and slot.item.id == item.id and slot.quantity < item.max_stack:
				var space: int = item.max_stack - slot.quantity
				var add_amount: int = min(space, remaining)
				slot.quantity += add_amount
				remaining -= add_amount
				if remaining <= 0:
					inventory_changed.emit()
					return 0

	# 2) 남은 수량은 빈 슬롯에 새로 채운다
	for i in range(slots.size()):
		if remaining <= 0:
			break
		if slots[i] == null:
			var add_amount: int = min(item.max_stack, remaining)
			slots[i] = {"item": item, "quantity": add_amount}
			remaining -= add_amount

	inventory_changed.emit()
	return remaining

## 특정 슬롯에서 개수만큼 제거 (0 이하가 되면 슬롯을 비운다)
func remove_item(slot_index: int, amount: int = 1) -> void:
	if slot_index < 0 or slot_index >= slots.size():
		return
	var slot = slots[slot_index]
	if slot == null:
		return
	slot.quantity -= amount
	if slot.quantity <= 0:
		slots[slot_index] = null
	inventory_changed.emit()

## 드래그 앤 드롭 등으로 슬롯끼리 내용을 맞바꾼다
func move_item(from_index: int, to_index: int) -> void:
	if from_index == to_index:
		return
	if from_index < 0 or to_index < 0:
		return
	if from_index >= slots.size() or to_index >= slots.size():
		return
	var temp = slots[to_index]
	slots[to_index] = slots[from_index]
	slots[from_index] = temp
	inventory_changed.emit()

func is_full() -> bool:
	for slot in slots:
		if slot == null:
			return false
	return true
