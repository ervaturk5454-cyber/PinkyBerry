extends Control

const FIRST_LEVEL := preload("res://Scenes/Levels/Level_01.tscn")
const VIDEO_SCREEN := preload("res://Scenes/Prefabs/LevelEndVideo.tscn")
const INTRO_VIDEO := preload("res://Assets/Video/PinkyBerryIntro.ogv")
const COVER_SIZE := Vector2(1190.55, 841.89)

@onready var artwork: Control = $Artwork
@onready var character: AnimatedSprite2D = $Artwork/Character
@onready var play_button: Button = $Artwork/PlayButton
@onready var settings_button: Button = $Artwork/SettingsButton
@onready var exit_button: Button = $Artwork/ExitButton
@onready var settings_dialog: AcceptDialog = $SettingsDialog
@onready var volume_slider: HSlider = $SettingsDialog/VolumeSlider
@onready var float_animation: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	resized.connect(_fit_artwork)
	_fit_artwork()

func _fit_artwork() -> void:
	var fit := minf(size.x / COVER_SIZE.x, size.y / COVER_SIZE.y)
	artwork.scale = Vector2.ONE * fit
	artwork.position = (size - COVER_SIZE * fit) * 0.5

func _on_play_pressed() -> void:
	play_button.disabled = true
	settings_button.disabled = true
	exit_button.disabled = true
	float_animation.stop(true)
	character.play(&"Walk")

	var walk := create_tween().set_parallel(true)
	walk.tween_property(character, "position:x", 1430.0, 0.95)
	walk.tween_property(character, "position:y", 483.0, 0.22)
	await walk.finished
	modulate = Color.BLACK
	var video_screen = VIDEO_SCREEN.instantiate()
	get_tree().root.add_child(video_screen)
	video_screen.play_video(INTRO_VIDEO, FIRST_LEVEL)

func _on_settings_pressed() -> void:
	volume_slider.set_value_no_signal(0.0 if AudioServer.is_bus_mute(0) else AudioServer.get_bus_volume_linear(0))
	settings_dialog.popup_centered()

func _on_volume_changed(value: float) -> void:
	AudioServer.set_bus_mute(0, value == 0.0)
	AudioServer.set_bus_volume_linear(0, maxf(value, 0.001))

func _on_exit_pressed() -> void:
	get_tree().quit()
