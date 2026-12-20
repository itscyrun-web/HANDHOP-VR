extends Node3D

func _ready() -> void:
    _make_arena()
    _make_player()

func _make_arena() -> void:
    var floor := StaticBody3D.new()
    floor.name = "Floor"
    add_child(floor)

    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = Vector3(24, 0.3, 24)
    mesh.mesh = box
    mesh.position.y = -0.15
    floor.add_child(mesh)

    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = box.size
    collision.shape = shape
    collision.position.y = -0.15
    floor.add_child(collision)

    _add_platform(Vector3(3, 0.5, -2), Vector3(2, 1, 2))
    _add_platform(Vector3(-3, 0.8, -4), Vector3(2, 1.6, 2))
    _add_platform(Vector3(0, 1.5, -7), Vector3(3, 0.4, 3))
    _add_platform(Vector3(5, 1, -6), Vector3(2, 2, 2))
    _add_platform(Vector3(-6, 0.5, 1), Vector3(2, 1, 2))

func _add_platform(pos: Vector3, size: Vector3) -> void:
    var body := StaticBody3D.new()
    body.position = pos
    add_child(body)

    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = size
    mesh.mesh = box
    body.add_child(mesh)

    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = size
    collision.shape = shape
    body.add_child(collision)

func _make_player() -> void:
    var player := CharacterBody3D.new()
    player.name = "Player"
    player.position = Vector3(0, 1.2, 3)
    player.set_script(load("res://scripts/vr_player.gd"))
    add_child(player)
