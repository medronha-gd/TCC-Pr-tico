extends Area2D
class_name PathMaker

signal plat_counter_changed(amount: int)

var marker

static var plataform_counter: int = 0
# Só pra clarificar variaveis estaticas tem seu valor compartilhado em cada uma das suas instancias

const STATIC_PLATAFORM = preload("uid://dhgak7ga5sqce")


func _ready() -> void:
	_connect_signals()
	
	plataform_counter = 0
	
	
	for child in get_children():
		if child is Marker2D:
			marker = child
			break


func _connect_signals() -> void:
	self.body_entered.connect(_on_body_entered)


func _replace_body(body: RigidBody2D) -> void:
	body.call_deferred("queue_free")
	
	var new_plat: StaticBody2D = STATIC_PLATAFORM.instantiate()
	
	marker.add_child(new_plat)
	
	new_plat.global_position = marker.global_position
	
	plataform_counter += 1
	plat_counter_changed.emit(plataform_counter)


func _on_body_entered(body: RigidBody2D) -> void:
	if body is PushableObject:
		_replace_body(body)
