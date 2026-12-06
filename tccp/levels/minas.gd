class_name Minas extends Node2D
## Vou me jogar do quarto andar do Anglo

@export var counter_manager: CounterManager

@export_category("JovemLenhador spawpoint")
@export var jovem_lenhador: Node2D
@export var point: Marker2D

var caixas_posicionadas: bool = false

func _ready() -> void:
	counter_manager.max_plataforms_replaced.connect(_on_max_reached)

func _on_max_reached() -> void:
	caixas_posicionadas = true
	

func move_jovem_lenhador() -> void:
	if jovem_lenhador == null and point == null:
		return
	
	jovem_lenhador.global_position = point.global_position
