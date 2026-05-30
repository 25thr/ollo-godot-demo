extends Node
## Ollo SDK Auto-Capture Mode Autoloader
##
## This uses Ollo SDK's built-in OpenCV backend to handle camera capture automatically.
## Ideal for quick prototyping or desktop use where a local webcam is available.
##
## Optional model path:
## - Allows specifying a custom model file path (useful when not using the default model directory).
## - If no path is passed, Ollo SDK will auto-resolve the default model.
##
## Error handling:
## - Model not found: error 2 or 3
## - Camera open failure: error 4 or 5
## - Internal SDK exception: error 6

var bridge: OlloGodotBridge
var started: bool = false

func _ready():
	bridge = OlloGodotBridge.new()

	# Optional: specify model path if needed
	# Example:
	# if bridge.start(ProjectSettings.globalize_path("res://bin/face_landmarker.task")):
	# Otherwise, let SDK handle it internally
	if bridge.start():
		started = true
		print("[OK] Ollo SDK started (Auto-capture mode)")
		print("Version: ", bridge.get_version())
	else:
		push_error("[!] Ollo SDK: " + bridge.get_last_error_string())

func _process(_delta: float) -> void:
	if started:
		# Drain queued Ollo SDK events (low-latency blink callbacks)
		bridge.poll_blink_events()
