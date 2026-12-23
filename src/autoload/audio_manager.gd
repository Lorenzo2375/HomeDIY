extends Node

@onready var sfx_click: AudioStreamPlayer = $SfxClick
@onready var sfx_interruttoreON: AudioStreamPlayer = $SfxInterruttoreON
@onready var sfx_interruttoreOFF: AudioStreamPlayer = $SfxInterruttoreOFF
@onready var sfx_Hammer: AudioStreamPlayer = $SfxHammer

func play_click() -> void:
	# Varia leggermente il pitch (tono) per evitare l'effetto "mitragliatrice" ripetitivo
	sfx_click.pitch_scale = randf_range(1.8, 1.97)
	sfx_click.play()

func play_interruttore() -> void:
	# Aspetta la fine del frame corrente così la stanza ha già aggiornato visible
	call_deferred("play_interruttore_sfondo")

func play_interruttore_sfondo() -> void:
	var scena_corrente = get_tree().current_scene
	if not scena_corrente:
		return
	
	# Cerca il nodo Sfondo_light dentro la stanza (anche se è annidato)
	var sfondo_light = scena_corrente.find_child("sfondo_light", true, false)
	
	if sfondo_light and sfondo_light is CanvasItem:
		if sfondo_light.visible:
			sfx_interruttoreON.play()   # La luce si è appena accesa
		else:
			sfx_interruttoreOFF.play()  # La luce si è appena spenta


func play_Hammer() -> void:
	sfx_Hammer.play()

func _ready() -> void:
	# Intercetta ogni nuovo nodo aggiunto all'albero di gioco (anche nei cambi scena)
	get_tree().node_added.connect(_on_node_added)
	# Collega i bottoni già presenti all'avvio (es. quelli dell'HUD)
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
	elif not bottone.is_in_group("no_sfx"):
		# Solo per i bottoni normali senza un gruppo specifico
		bottone.pressed.connect(play_click)
