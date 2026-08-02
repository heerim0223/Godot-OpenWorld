extends Control
class_name CoinUI

@onready var badge: NinePatchRect = $Badge
@onready var label: Label = $Badge/Label

func _ready() -> void:
	PlayerStats.coins_changed.connect(_refresh)
	_refresh()

func _refresh() -> void:
	label.text = str(PlayerStats.coins)
