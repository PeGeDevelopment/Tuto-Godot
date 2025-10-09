extends State
class_name Start_Jump_State

func enter_state() -> void:
	await get_tree().create_timer(0.5).timeout # attendre que l'animation décole du sol
	owner.velocity.y = owner.jump_velocity

func update(_delta: float) -> void:
	if owner.anim_player.current_animation == "Start_Jump":
		await owner.anim_player.animation_finished # on attend que l'animation de saut soit finie
		owner.state_machine.set_state("Idle_Jump")
