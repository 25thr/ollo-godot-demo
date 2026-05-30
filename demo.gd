extends Node3D

@onready var sphere = $Sphere
@onready var state_label = $CanvasLayer/StateLabel
@onready var event_label = $CanvasLayer/EventLabel

var base_material: StandardMaterial3D
var blink_count := 0

const QUALITY_STR := {
	0: "NORMAL",
	1: "FAST",
	2: "PARTIAL",
	3: "PROLONGED",
}

func _ready():
	# Grab or create cube material
	base_material = sphere.get_active_material(0)
	if base_material == null:
		base_material = StandardMaterial3D.new()
		sphere.set_surface_override_material(0, base_material)

	# Connect the blink_detected signal from the global bridge
	Blinkd.bridge.connect("blink_detected", Callable(self, "_on_blink_detected"))

func _on_blink_detected(sequence: int, t: float, duration_ms: float, quality: int) -> void:
	# Update floating label text
	event_label.text = "Blink #%d\n%.1f ms\n%s\nT=%.2fs" % [
		sequence,
		duration_ms,
		QUALITY_STR.get(quality, "UNKNOWN"),
		t
	]

	# Flash the material red briefly
	var tween = create_tween()
	tween.tween_property(base_material, "emission", Color.RED, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(base_material, "emission", Color.WHITE, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)

func _process(_delta: float) -> void:
	var closed: bool = Blinkd.bridge.eye_closed
	state_label.text = "Eyes are %s" % ("closed" if closed else "open")
