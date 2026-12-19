extends CharacterBody2D
@export var hp = 100
@export var speed = 80
@export var damage = 5
@export var cooldown = 1.5
var wait = 1.0
var dead = false

func _ready():
	$"../UI/BossHP".max_value = hp
	$"../UI/BossHP".value = hp
	
func _physics_process(delta):
	if dead:
		return
	var player = $"../Player"
	var gap = player.position.x - position.x
	print("gap ", gap)
	velocity.y += 1200 * delta
	velocity.x = 0
	if abs(gap) > 100:
		velocity.x = sign(gap) * speed
	$AnimatedSprite2D.flip_h = gap > 0
	if $AnimatedSprite2D.animation != "attack" or not $AnimatedSprite2D.is_playing():
		$AnimatedSprite2D.play("walk" if velocity.x != 0 else "idle")
	move_and_slide()
	wait -= delta
	if abs(gap) <= 100 and wait <= 0:
		wait = cooldown
		$AnimatedSprite2D.play("attack")
		player.take_damage(damage)
		
func take_damage(amount):
	if dead:
		print("I got hit")
		return
	hp -= amount
	$"../UI/BossHP".value = hp
	if hp <=0:
		dead = true
		$AnimatedSprite2D.play("death")
		await get_tree().create_timer(1.0).timeout
		$"../UI".show_win()
		queue_free()
		
