extends State
class_name HitState

@onready var timer: Timer = $Timer

@export var damageable: Damageable
@export var dead_state: State
@export var dead_animation_node: String = "dead"
@export var knockback_speed: float = 100.0
@export var return_state: State

func _ready():
	damageable.connect("on_hit", on_damageable_hit)

func on_enter():
	timer.start()

func on_exit():
	character.velocity = Vector2.ZERO

func on_damageable_hit(_node: Node, _damage_taken: int, knockback_direction: Vector2):
	if damageable.health > 0:
		character.velocity = knockback_speed * knockback_direction
		emit_signal("interrupt_state", self)
	else:
		emit_signal("interrupt_state", dead_state)
		playback.travel(dead_animation_node)


func _on_timer_timeout() -> void:
	next_state = return_state
