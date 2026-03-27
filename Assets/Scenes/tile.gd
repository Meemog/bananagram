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
        global_position = get_global_mouse_position() + _mouse_offset
    elif event.is_action_released("click"):
        if area.get_overlapping_areas().size() > 0:
            var slot_areas: Array[Area2D] = area.get_overlapping_areas()
            var current_lowest = INF
            var lowest_index = -1
            for i in range(slot_areas.size()):
                var distance_to_mouse = (slot_areas[i].global_position - get_global_mouse_position()).length()
                if distance_to_mouse < current_lowest:
                    current_lowest = distance_to_mouse
                    lowest_index = i
            var slot: Node2D = area.get_overlapping_areas()[lowest_index]
            global_position = slot.global_position
        _is_clicked_on = false
    elif event.is_action_pressed("rightClick"):
        if _is_clicked_on:
            _is_clicked_on = false
            global_position = _original_pos
    
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
            _mouse_offset = global_position - get_global_mouse_position()
            _original_pos = global_position
            _is_clicked_on = true
