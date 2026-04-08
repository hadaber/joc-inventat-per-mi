extends CharacterBody2D

var speed = 100
var lives = 3
var can_take_damage = true

@onready var lives_label = get_node("/root/Node2D/CanvasLayer/LivesLabel")
@onready var damage_sound = $AudioStreamPlayer2D


func _ready():
	lives_label.text = "❤️ Vides: " + str(lives)
func _physics_process(_delta):
	var direction = Vector2.ZERO
	
	
	if Input.is_action_pressed("moure_dreta"):
		direction.x += 1
	if Input.is_action_pressed("moure_esquerra"):
		direction.x -= 1
	if Input.is_action_pressed("moure_avall"):
		direction.y += 1
	if Input.is_action_pressed("moure_amunt"):
		direction.y -= 1
	
	velocity = direction.normalized() * speed
	move_and_slide()
	
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		
		if collision.get_collider().name == "paret":
			take_damage()


func take_damage():
	if can_take_damage:
		lives -= 1
		damage_sound.play()
		lives_label.text = "❤️ Vides: " + str(lives)
		print("❤️ Vides:", lives)
		
		can_take_damage = false
		await get_tree().create_timer(1.0).timeout
		can_take_damage = true
		
		if lives <= 0:
			
			print("HAS PERDUT")
			get_tree().change_scene_to_file("res://gameover.tscn")
			
