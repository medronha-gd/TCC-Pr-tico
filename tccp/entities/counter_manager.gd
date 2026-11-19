class_name CounterManager extends Node

signal max_plataforms_replaced

@onready var path_mks: Array[Node] = get_tree().get_nodes_in_group("PathMakers")

@export var max_count: int = 1


func _ready() -> void:
	for pm in path_mks:
		pm.plat_counter_changed.connect(_check_platform_count)
	
	
func _check_platform_count(amount: int) -> void:
	if amount == max_count:
		max_plataforms_replaced.emit()
