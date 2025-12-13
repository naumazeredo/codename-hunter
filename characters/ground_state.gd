extends State
class_name GroundState

@export var air_state: State
@export var attack_state: State
@export var jump_animation_name: String = "jump_start"
@export var attack_animation_name: String = "attack_1"

func state_process(_delta: float):
	if !character.is_on_floor():
		next_state = air_state

func state_input(event: InputEvent):
	if event.is_action_pressed("jump"):
		jump()
	
	if event.is_action_pressed("attack"):
		attack()

func jump():
	character.velocity.y = character.jump_velocity
	next_state = air_state
	playback.travel(jump_animation_name)

func attack():
	next_state = attack_state
	playback.travel(attack_animation_name)
