extends CharacterBody2D
var attacking = false
var hp = 100
func _physics_process(delta):
	velocity.y += 1200 * delta
	var dir = Input.get_axis("Left", "Right")
	velocity.x = dir * 250
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -450
	if dir != 0:
		$AnimatedSprite2D.flip_h = dir < 0
		$Hitbox.position.x = 60 * sign(dir)
	move_and_slide()
	if Input.is_action_just_pressed("ATTACK") and not attacking:
		attack()
	if not attacking:
		$AnimatedSprite2D.play("walk" if dir != 0 else "idle")
		
func attack():
	attacking = true
	$AnimatedSprite2D.play("ATTACK")
	var boss = get_node_or_null("../Boss")
	print("boss: ", boss, " me: ", position.x)
	if boss and abs(boss.position.x - position.x) < 250:
		boss.take_damage(10)
		$HitSound.play()
	await get_tree().create_timer(0.4).timeout
	attacking = false
func take_damage(amount):
	$HurtSound.play()
	hp -= amount
	$"../UI/PlayerHP".value = hp
	if hp <= 0:
		get_tree().reload_current_scene.call_deferred()
func _ready():
	$"../UI/PlayerHP".value = hp
