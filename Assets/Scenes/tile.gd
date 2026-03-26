extends Node2D

var _is_clicked_on: bool = false
var _mouse_offset: Vector2 = Vector2.ZERO
var _original_pos: Vector2 = Vector2.ZERO
var area: Area2D

func _ready() -> void:
    area = $Area2D

func _process(delta: float) -> void:
    pass
    
func _input(event: InputEvent) -> void:
    if event is InputEventMouseMotion and _is_clicked_on:
        position = get_global_mouse_position() + _mouse_offset
    elif event.is_action_released("click"):
        _is_clicked_on = false
    elif event.is_action_pressed("rightClick"):
        _is_clicked_on = false
        position = _original_pos
    
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
            _mouse_offset = position - get_global_mouse_position()
            _original_pos = position
            _is_clicked_on = true
