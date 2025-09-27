extends KinematicBody2D

const UP = Vector2(0, -1)
const Gravity = 20
const speed = 200
const Jump_Height = 500
var motion = Vector2()


func _ready():
	$AnimatedSprite.play("idle")

# warning-ignore:unused_argument
func _physics_process(delta):
	motion.y += Gravity
	if Input.is_action_pressed("ui_right"):
		motion.x = speed
		$AnimatedSprite.flip_h = false
		$AnimatedSprite.play("run")
	elif Input.is_action_pressed("ui_left"):
		motion.x = -speed
		$AnimatedSprite.flip_h = true
		$AnimatedSprite.play("run")
	else:
		motion.x = 0
		$AnimatedSprite.play("idle")
		
	if is_on_floor():
		if Input.is_action_pressed("ui_up"):
			motion.y = -Jump_Height
			$AnimatedSprite.play("jump")
			
	motion = move_and_slide(motion, UP)
	pass


func _on_enemy_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	get_tree().change_scene("res://GAME OVER.tscn")
	pass # Replace with function body.
