extends Node2D
@onready var luce_accesa: Sprite2D = $luceAccesa
@onready var luce_spenta: Sprite2D = $luceSpenta


func _on_interruttore_luce_pressed() -> void:
	luce_accesa.visible = not luce_accesa.visible
	luce_spenta.visible = not luce_accesa.visible
	EventBus.interactable_clicked.emit("interruttore_camera")
