extends Area2D
## Detecta quando uma caixa entra na area de morte e a posiciona numa area segura

@export_category("Referencia da posição de respawn")
@export var respawn_point: Marker2D # A caixa vai reaparecer na posição desse Marker2D


func _init() -> void:
	self.body_entered.connect(_on_body_entered)


func _on_body_entered(body: PhysicsBody2D) -> void:
	if respawn_point == null:
		return

	if body is PushableObject:
		var new_transform: Transform2D = Transform2D(body.global_transform.get_rotation(), respawn_point.global_position)

		body.linear_velocity = Vector2.ZERO
		body.angular_velocity = 0.0

		PhysicsServer2D.body_set_state(body.get_rid(), PhysicsServer2D.BODY_STATE_TRANSFORM, new_transform)

		body.reset_physics_interpolation()
