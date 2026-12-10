extends CanvasLayer

@export var vila_1: PackedScene

@export_category("Nodes")
@export var fundo_texto: TextureRect
@export var intro_text: RichTextLabel
@export var scroll_container: ScrollContainer
@export var start: Button

@export_category("Variables")
@export var scroll_speed: float = 30.0

@onready var scroll_tween: Tween

var start_is_visible: bool = false


func _ready() -> void:
	_connect_signals()
	_init_nodes()
	
	Fader.fade(Fader.FadeType.FADE_OUT)
	
	_bg_rect_tween()
	_animate_alpha(intro_text)
	
	await get_tree().process_frame
	_scroll_tween()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo() and not start_is_visible:
			_skip_scroll_tween()
			_activate_start_button()
	


func _connect_signals() -> void:
	start.pressed.connect(_on_start_pressed, 4)


func _init_nodes() -> void:
	start.disabled = true
	start.self_modulate = Color.TRANSPARENT
	


func _activate_start_button() -> void:
	start.disabled = false
	_animate_alpha(start, 0.5)


func _bg_rect_tween() -> void:
	UIAnimation.animate_slide_from_left(fundo_texto, 0.0, 1.5)
	_animate_alpha(fundo_texto)


func _animate_alpha(node: Node, duration: float =  2.0) -> void:
		var tween: Tween = get_tree().create_tween()
		tween.tween_property(node, "self_modulate", Color.WHITE, duration).from(Color.TRANSPARENT).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)


func _skip_scroll_tween() -> void:
	if scroll_tween and scroll_tween.is_valid():
		scroll_tween.kill()
	
	var v_bar: VScrollBar = scroll_container.get_v_scroll_bar()
	
	scroll_container.scroll_vertical = int(v_bar.max_value - v_bar.page)


func _scroll_tween() -> void:
	var v_bar: VScrollBar = scroll_container.get_v_scroll_bar()
	var max_scroll: int = int(v_bar.max_value - v_bar.page)

	scroll_tween = get_tree().create_tween()
	scroll_tween.tween_property(scroll_container, "scroll_vertical", max_scroll, scroll_speed).from(0)
	
	await scroll_tween.finished
	
	if not start_is_visible:
		_activate_start_button()


func _on_start_pressed() -> void:
	#await Fader._fade_in_out()
	await get_tree().process_frame
	get_tree().change_scene_to_packed(vila_1)
