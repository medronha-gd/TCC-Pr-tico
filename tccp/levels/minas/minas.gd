class_name Minas extends Node2D
## Vou me jogar do quarto andar do Anglo

@export_category("Tween Nodes")
@export var fogo_light: PointLight2D # Usado para animar a luz lol
@export var lampada_light: PointLight2D

@export_category("Nodes")
@export var counter_manager: CounterManager


func _ready() -> void:
	_fire_flicker_tween(fogo_light)
	_fire_flicker_tween(lampada_light)
	
	counter_manager.max_plataforms_replaced.connect(_set_saved_jovem_lenhador_true)


func _set_saved_jovem_lenhador_true() -> void:
	Flags.salvou_neto_caverna = true
	


#region Tweens
func _fire_flicker_tween(node: Node) -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.set_loops()
	
	tween.tween_property(node, "energy", 0.5, 1.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(node, "energy", 1.0, 1.5).set_ease(Tween.EASE_OUT_IN).set_trans(Tween.TRANS_SINE)
#endregion
