extends Node2D

@export var x_tile_apothem = 5
@export var y_tile_apothem = 5

var _slot_scene: PackedScene = preload("res://Assets/Scenes/slot.tscn")

var OFFSET = 160

var _origin_pos: Vector2
var _slot_node: Node

func _ready() -> void:
    _origin_pos = $Origin.global_position
    _slot_node = $Slots
    
    for x in range(-x_tile_apothem, x_tile_apothem+1):
        for y in range (-y_tile_apothem, y_tile_apothem+1):
            _create_slot(Vector2i(x, y))
            print(Vector2(x, y))

func _create_slot(pos: Vector2i):
    var slot: Node2D = _slot_scene.instantiate()
    slot.global_position = _origin_pos + Vector2(pos*OFFSET)
    _slot_node.add_child(slot)
