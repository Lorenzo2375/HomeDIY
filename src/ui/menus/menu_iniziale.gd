extends Control
## Menù iniziale di HomeDIY.



@export_file("*.tscn") var scenaGioco: String = ""

@export var fileSalvataggio: String = "user://salvataggio.save"


const PAUSA := preload("res://src/ui/menus/menu_pausa.tscn")
const IMPOSTAZIONI := preload("res://src/ui/menus/menu_impostazioni.tscn")
const CREDITI := preload("res://src/ui/menus/menu_crediti.tscn")
var _pannello_impostazioni: Control = null
var _pannello_crediti: Control = null

@onready var btnNuova: Button = $Menu/NuovaPartita
@onready var btnRiprendi: Button = $Menu/RiprendiPartita


func _ready() -> void:
	btnRiprendi.disabled = not FileAccess.file_exists(fileSalvataggio)
	btnNuova.grab_focus()


func _avviaGioco() -> void:
	if scenaGioco == "":
		push_warning("MenuIniziale: manca la scena del gioco. Selezionala nell'Ispettore (campo 'Scena Gioco').")
		return
	_attivaPausa()
	get_tree().change_scene_to_file(scenaGioco)



func _attivaPausa() -> void:
	var radice := get_tree().root
	if radice.has_node("MenuPausa"):
		return
	radice.add_child(PAUSA.instantiate())


func _onNuovaPartitaPressed() -> void:
	_avviaGioco()


func _onRiprendiPartitaPressed() -> void:
	_avviaGioco()


func _onImpostazioniPressed() -> void:
	if _pannello_impostazioni != null:
		return
	_pannello_impostazioni = IMPOSTAZIONI.instantiate()
	add_child(_pannello_impostazioni)
	_pannello_impostazioni.chiuso.connect(func():
		_pannello_impostazioni = null
		$Menu/Impostazioni.grab_focus()
	)


func _onCreditiPressed() -> void:
	if _pannello_crediti != null:
		return
	_pannello_crediti = CREDITI.instantiate()
	add_child(_pannello_crediti)
	_pannello_crediti.chiuso.connect(func():
		_pannello_crediti = null
		$Menu/Crediti.grab_focus()
	)


func _onEsciPressed() -> void:
	get_tree().quit()
