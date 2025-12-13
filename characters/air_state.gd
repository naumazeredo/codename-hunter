extends State
class_name AirState

@export var landing_state: State
@export var landing_animation_name: String = "jump_end"
@export var double_jump_animation_name: String = "double_jump"

func state_process(_delta):
	if character.is_on_floor():
		next_state = landing_state

func state_input(event: InputEvent):
	if event.is_action_pressed("jump") and !character.has_double_jumped:
		double_jump()

func on_exit():
	if next_state == landing_state:
		playback.travel(landing_animation_name)
		character.has_double_jumped = false

func double_jump():
	character.velocity.y = character.double_jump_velocity
	character.has_double_jumped = true
	playback.travel(double_jump_animation_name)
