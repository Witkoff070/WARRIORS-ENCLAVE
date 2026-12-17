extends CharacterBody2D
var attacking = false

func _physics_process(delta):
	velocity.y += 1200 * delta
	var dir = Input.get_axis("Left", "Right")
	velocity.x = dir * 250
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -450
	if dir != 0:
		$AnimatedSprite2D.flip_h = dir < 0
		$Hitbox.position.x = 40 * sign(dir)
	move_and_slide()
	if Input.is_action_just_pressed("ATTACK") and not attacking:
		attack()
	if not attacking:
		$AnimatedSprite2D.play("walk" if dir != 0 else "idle")
		
func attack():
	attacking = true
	$AnimatedSprite2D.play("ATTACK")
	for body in $Hitbox.get_overlapping_bodies():
		if body.has_method("take_damage"):
			body.take_damage(10)
	await $AnimatedSprite2D.animation_finished
	attacking = false
