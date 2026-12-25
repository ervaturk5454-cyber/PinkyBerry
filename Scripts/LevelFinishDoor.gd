extends Area2D

@export var next_scene: PackedScene
@export var ending_video: VideoStream
@export var retry_video: VideoStream
var triggered := false
const VIDEO_SCREEN = preload("res://Scenes/Prefabs/LevelEndVideo.tscn")

func _on_body_entered(body: Node2D) -> void:
	if triggered or not body.is_in_group("Player"):
		return
	triggered = true
	set_deferred("monitoring", false)
	# Completing a level must not run the death/respawn animation.
	body.set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	var target_scene: PackedScene = next_scene
	# Keep the first exit working even if the editor clears its scene override.
	if target_scene == null and get_tree().current_scene.scene_file_path == "res://Scenes/Levels/Level_01.tscn":
		target_scene = load("res://Scenes/Levels/Level_02.tscn") as PackedScene
	# Let all Berry collection signals from this physics frame finish first.
	await get_tree().process_frame
	var all_collected := true
	for berry in get_tree().current_scene.get_node("Coins").get_children():
		if not berry.collected:
			all_collected = false
			break

	var result_video: VideoStream = ending_video
	if all_collected:
		GameManager.level_start_score = GameManager.score
		AudioManager.level_complete_sfx.play()
	else:
		GameManager.score = GameManager.level_start_score
		target_scene = load(get_tree().current_scene.scene_file_path) as PackedScene
		result_video = retry_video

	if result_video == null:
		if target_scene != null:
			SceneTransition.load_scene(target_scene)
		return
	var video_screen = VIDEO_SCREEN.instantiate()
	get_tree().root.add_child(video_screen)
	video_screen.play_video(result_video, target_scene)
