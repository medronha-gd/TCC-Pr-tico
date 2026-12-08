class_name Minas extends Node2D
## Vou me jogar do quarto andar do Anglo

@export var fogo_light: PointLight2D # Usado para animar a luz lol

@export var counter_manager: CounterManager

@export_category("JovemLenhador spawpoint")
@export var jovem_lenhador: Node2D
@export var point: Marker2D


var caixas_posicionadas: bool = false


func _ready() -> void:
	counter_manager.max_plataforms_replaced.connect(_on_max_reached)
	_fire_flicker_tween()


func _on_max_reached() -> void:
	caixas_posicionadas = true
	

func move_jovem_lenhador() -> void:
	if jovem_lenhador == null and point == null:
		return
	
	jovem_lenhador.global_position = point.global_position

func _fire_flicker_tween() -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.set_loops()
	
	tween.tween_property(fogo_light, "energy", 0.5, 2).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(fogo_light, "energy", 1.0, 2).set_ease(Tween.EASE_OUT_IN)
