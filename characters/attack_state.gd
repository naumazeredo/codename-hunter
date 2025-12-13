extends State
class_name AttackState

@export var attack1_name: String = "attack_1"
@export var attack2_name: String = "attack_2"
@export var return_state_name: String = "move"
@export var return_state: State

@onready var input_buffer: Timer = $Timer

func state_input(event: InputEvent):
	if event.is_action_pressed("attack"):
		input_buffer.start()

func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if anim_name == attack1_name:
		if input_buffer.is_stopped():
			next_state = return_state
			playback.travel(return_state_name)
		else:
			playback.travel(attack2_name)
		
	if anim_name == attack2_name:
		next_state = return_state
		playback.travel(return_state_name)
