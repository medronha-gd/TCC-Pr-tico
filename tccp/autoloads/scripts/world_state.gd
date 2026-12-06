extends Node

enum TimeState {
	ONE,
	TWO
}

var current_state: TimeState

func _init() -> void:
	current_state = TimeState.ONE

func _ready() -> void:
	_connect_signals()
	
func _connect_signals() -> void:
	SignalBus.half_timer_finished.connect(_change_to_state_two)
	
func _change_to_state_two() -> void:
	current_state = TimeState.TWO
