extends CharacterBody2D

@export var speed: float = 200.0
@export var jump_velocity: float = -300.0
@export var double_jump_velocity: float = -250.0

var has_double_jumped: bool = false
var direction: Vector2 = Vector2.ZERO

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var sprite: Sprite2D = $Sprite2D
@onready var state_machine: CharacterStateMachine = $CharacterStateMachine

func _ready():
	animation_tree.active = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_vector("left", "right", "up", "down")
	if direction.x != 0 and state_machine.can_move():
		velocity.x = direction.x * speed 
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
	update_animation_parameters()
	update_facing_direction()

func update_facing_direction():
	if direction.x > 0:
		transform.x = Vector2(1.0, 0.0)
	if direction.x < 0:
		transform.x = Vector2(-1.0, 0.0)

func update_animation_parameters():
	animation_tree.set("parameters/move/blend_position", abs(direction.x))
