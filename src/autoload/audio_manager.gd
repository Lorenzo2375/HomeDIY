extends Node

@onready var sfx_click: AudioStreamPlayer = $SfxClick
@onready var sfx_interruttoreON: AudioStreamPlayer = $SfxInterruttoreON
@onready var sfx_interruttoreOFF: AudioStreamPlayer = $SfxInterruttoreOFF
@onready var sfx_Hammer: AudioStreamPlayer = $SfxHammer
@onready var BookOpen: AudioStreamPlayer = $BookOpen
@onready var BookTurn: AudioStreamPlayer = $BookTurn
@onready var BookClose: AudioStreamPlayer = $BookClose
@onready var PianoON: AudioStreamPlayer = $PianoON
@onready var PianoGas: AudioStreamPlayer = $PianoGas
@onready var PianoOFF: AudioStreamPlayer = $PianoOFF

func play_click() -> void:
	sfx_click.pitch_scale = randf_range(1.8, 1.97)
	sfx_click.play()

func play_interruttore() -> void:
	call_deferred("play_interruttore_sfondo")

func play_interruttore_sfondo() -> void:
	var scena_corrente = get_tree().current_scene
	if not scena_corrente:
		return
	
	var sfondo_light = scena_corrente.find_child("sfondo_light", true, false)
	
	if sfondo_light and sfondo_light is CanvasItem:
		if sfondo_light.visible:
			sfx_interruttoreON.play() 
		else:
			sfx_interruttoreOFF.play()

func play_BookOpen() -> void:
	BookOpen.play()

func play_BookTurn() -> void:
	sfx_click.pitch_scale = randf_range(0.95, 1.05)
	BookTurn.play()

func play_BookClose() -> void:
	BookClose.play()

func play_Hammer() -> void:
	sfx_Hammer.play()

func play_piano() -> void:
	PianoON.play()
	await PianoON.finished
	if not PianoGas.playing:
		PianoGas.play()

func stop_piano() -> void:
	if PianoGas.playing:
		PianoGas.stop()
	await PianoGas.playing
	PianoOFF.play()

func _ready() -> void:
	get_tree().node_added.connect(_on_node_added)
	_collega_bottoni_ricorsivo(get_tree().root)

func _on_node_added(nodo: Node) -> void:
	if nodo is BaseButton:
		_connetti_bottone(nodo)

func _collega_bottoni_ricorsivo(nodo: Node) -> void:
	if nodo is BaseButton:
		_connetti_bottone(nodo)
	for figlio in nodo.get_children():
		_collega_bottoni_ricorsivo(figlio)

func _connetti_bottone(bottone: BaseButton) -> void:
	if bottone.is_in_group("Interrutori"):
		bottone.pressed.connect(func(): play_interruttore())
	elif bottone.is_in_group("Martello"):
		bottone.pressed.connect(func(): play_Hammer())
	elif bottone.is_in_group("NoSfx"):
		pass
	elif not bottone.is_in_group("no_sfx"):
		bottone.pressed.connect(play_click)
