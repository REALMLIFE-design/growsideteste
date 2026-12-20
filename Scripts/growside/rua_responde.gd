extends Node
class_name RuaResponde

## A rua responde a fama do Levi. Sem tocar no NPC da base: um observador
## leve olha de 2 em 2 segundos se tem pedestre por perto e, se tiver,
## solta um cumprimento que muda com o nivel da fama — do anonimato ao
## "Fala, chefe!" de quem sabe de quem e a cidade.

const RAIO_DA_RUA := 6.0
const INTERVALO_OBSERVACAO := 2.0
const INTERVALO_MINIMO_FALA := 12.0

const FRASES := {
	"anonimo": [
		"Anda logo que o onibus ja vai.",
		"Que frio hoje, hein.",
		"Ta caro tudo, so o sal nao.",
	],
	"conhecido": [
		"E o Levi, ne? Vi tu vendendo la na esquina.",
		"Fala, meuembro. Fechou um ontem, fechou dez hoje.",
		"Se precisar de bagulho, todo mundo sabe quem procurar.",
	],
	"respeitado": [
		"Fala, chefe! Ponto de voces ta bombando.",
		"Respeito, Smoke Way. A quadra agradece.",
		"Meu pai quer trabalhar com voce, chefe. Toma jeito nele.",
	],
	"chefe_da_cidade": [
		"Fala, chefe! E um privilégio ser cumprimentado.",
		"A cidade e sua, todo mundo sabe. So de respirar perto eu ja me sinto seguro.",
		"Deixa eu carregar essa sacola pra ti, chefe!",
	],
}

static var _cooldown := 0.0

var _tick := 0.0
var _aviso: Label
var _timer_fala: SceneTreeTimer = null

func _ready() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 49
	add_child(hud)
	_aviso = Label.new()
	_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aviso.add_theme_font_size_override("font_size", 24)
	_aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_aviso.offset_top = 130.0
	_aviso.offset_bottom = 170.0
	_aviso.visible = false
	hud.add_child(_aviso)

func _process(delta: float) -> void:
	_tick += delta
	_cooldown = maxf(0.0, _cooldown - delta)
	if _tick < INTERVALO_OBSERVACAO:
		return
	_tick = 0.0
	if _cooldown > 0.0:
		return
	_olhar_a_rua()

func _tier_da_fama() -> String:
	if Comendador.cidade_sabidamente_dele:
		return "chefe_da_cidade"
	if Clientela.reputacao >= 10:
		return "respeitado"
	if Clientela.total_vendas >= 5:
		return "conhecido"
	return "anonimo"

func _olhar_a_rua() -> void:
	var player := get_tree().get_first_node_in_group("Player")
	if player == null or not player is Node3D:
		return
	for npc in get_tree().get_nodes_in_group("NPC"):
		if npc is Node3D and npc.global_position.distance_to(player.global_position) <= RAIO_DA_RUA:
			_cumprimentar(_tier_da_fama())
			return

func _cumprimentar(tier: String) -> void:
	var lista: Array = FRASES[tier]
	var frase: String = lista[randi() % lista.size()]
	_aviso.text = "\"%s\"" % frase
	_aviso.visible = true
	_cooldown = INTERVALO_MINIMO_FALA
	var timer := get_tree().create_timer(3.5)
	timer.timeout.connect(func() -> void:
		if is_instance_valid(_aviso) and _cooldown >= INTERVALO_MINIMO_FALA - 0.1:
			_aviso.visible = false)
