extends "res://Scripts/Enemy.gd"

const SHEET = preload("res://Assets/Spritesheet/boss.png")
const FRAME_X = [33, 312, 590, 860, 1129, 1391, 1655, 1914]

@export var finish_door: Area2D
var health := 3

func _ready() -> void:
	var frames := SpriteFrames.new()
	frames.add_animation(&"Walk")
	frames.set_animation_speed(&"Walk", 9.0)
	for x in FRAME_X:
		var frame := AtlasTexture.new()
		frame.atlas = SHEET
		frame.region = Rect2(x, 49, 244, 272)
		frame.filter_clip = true
		frames.add_frame(&"Walk", frame)
	sprite.sprite_frames = frames
	super._ready()
	if is_instance_valid(finish_door):
		finish_door.monitoring = false

func try_stomp(player: CharacterBody2D) -> bool:
	if health == 0:
		return true

	var feet_y := player.global_position.y
	if player.velocity.y <= 0.0 or feet_y > global_position.y - 74.0:
		return false

	player.velocity.y = -630.0
	health -= 1
	if health == 0:
		if is_instance_valid(finish_door):
			var remaining_boss := false
			for boss in get_tree().get_nodes_in_group("Traps"):
				if boss.get_script() == get_script() and boss.finish_door == finish_door and boss.health > 0:
					remaining_boss = true
					break
			if not remaining_boss:
				finish_door.set_deferred("monitoring", true)
		queue_free()
	else:
		sprite.modulate = Color(1.0, 0.55, 0.55)
		create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.18)
	return true
