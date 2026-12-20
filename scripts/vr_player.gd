extends CharacterBody3D

@export var hand_push_strength: float = 5.0
@export var max_speed: float = 7.0
@export var gravity: float = 9.8

var origin: XROrigin3D
var left_hand: XRController3D
var right_hand: XRController3D
var previous_left := Vector3.ZERO
var previous_right := Vector3.ZERO
var tracking_ready := false

func _ready() -> void:
    origin = XROrigin3D.new()
    origin.name = "XROrigin3D"
    add_child(origin)

    var camera := XRCamera3D.new()
    camera.name = "XRCamera3D"
    origin.add_child(camera)

    left_hand = _add_hand("LeftHand", "left_hand")
    right_hand = _add_hand("RightHand", "right_hand")

    var openxr := XRServer.find_interface("OpenXR")
    if openxr and openxr.is_initialized():
        get_viewport().use_xr = true

func _add_hand(node_name: String, tracker_name: String) -> XRController3D:
    var hand := XRController3D.new()
    hand.name = node_name
    hand.tracker = tracker_name
    origin.add_child(hand)
    return hand

func _physics_process(delta: float) -> void:
    if not tracking_ready:
        previous_left = left_hand.global_position
        previous_right = right_hand.global_position
        tracking_ready = true
        return

    var push := _calculate_hand_push(left_hand, previous_left)
    push += _calculate_hand_push(right_hand, previous_right)

    previous_left = left_hand.global_position
    previous_right = right_hand.global_position

    velocity += push * hand_push_strength
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif velocity.y < 0.0:
        velocity.y = 0.0

    velocity.x = clampf(velocity.x, -max_speed, max_speed)
    velocity.z = clampf(velocity.z, -max_speed, max_speed)

    move_and_slide()
    origin.global_position = global_position

func _calculate_hand_push(hand: XRController3D, previous: Vector3) -> Vector3:
    var movement := hand.global_position - previous
    if movement.length() < 0.002:
        return Vector3.ZERO

    var query := PhysicsRayQueryParameters3D.create(
        hand.global_position,
        hand.global_position + Vector3.DOWN * 0.28
    )
    query.exclude = [get_rid()]
    var hit := get_world_3d().direct_space_state.intersect_ray(query)

    if not hit.is_empty():
        return Vector3(-movement.x, maxf(0.0, -movement.y), -movement.z)
    return Vector3.ZERO
