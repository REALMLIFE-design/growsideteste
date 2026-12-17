extends Node
class_name QuedaDoPonto

## A Queda do Ponto: quando a pressao da Da Mare passa de 85, eles partem
## pra cima. O assalto pausa a venda passiva do ponto e a quebrada grita.
## Defender e fisico: chegar perto do ponto com a equipe contratada corre
## os gatos mais rapido. Ignorar e deixar o rival tomar o movimento.

const GATILHO_PRESSAO := 85.0
const DURACAO_ASSALTO := 75.0
const REDUCAO_POR_MEMBRO := 0.8
const INTERVALO_CHECAGEM := 10.0
const COOLDOWN_ASSALTO := 180.0
const DISTANCIA_DEFESA := 8.0
const TEMPO_DEFESA := 5.0
const PRESSAO_APOS_DEFESA := 20.0

static var assalto_ativo := false

static func pressao_apos_defesa() -> float:
	return 30.0 if LarDoNino.tem("trave") else PRESSAO_APOS_DEFESA
static var tempo_restante := 0.0

var _tick := 0.0
var _cooldown := 0.0
var _t_defesa := 0.0
var _ultimo_aviso := -1

func _process(delta: float) -> void:
	_cooldown = maxf(0.0, _cooldown - delta)
	if assalto_ativo:
		tempo_restante -= delta
		_defesa_por_perto(delta)
		var segundo := int(tempo_restante)
		if segundo != _ultimo_aviso and segundo % 15 == 0:
			_ultimo_aviso = segundo
			_toast("DA MARE NO PONTO! Venda parada (%ds). Corre pra defender!" % segundo)
		if tempo_restante <= 0.0:
			_encerrar()
		return
	_tick += delta
	if _tick < INTERVALO_CHECAGEM:
		return
	_tick = 0.0
	if _cooldown > 0.0 or DaMare.dominada:
		return
	if DaMare.pressao >= _gatilho():
		_iniciar()

func _gatilho() -> float:
	return 95.0 if LarDoNino.tem("cameras") else GATILHO_PRESSAO

func _iniciar() -> void:
	assalto_ativo = true
	var membros := Gangue.contratados.size()
	# Fatia 107 (Colete do Varanda): com o colete grossinho, o assalto dura 25% menos.
	tempo_restante = DURACAO_ASSALTO * pow(REDUCAO_POR_MEMBRO, membros) * ColeteDoVaranda.fator_duracao()
	_ultimo_aviso = -1
	_toast("A DA MARE PARTIU PRA CIMA DO PONTO!\nA venda parou. Corre pra defender ou perde o movimento.")

func _defesa_por_perto(delta: float) -> void:
	var player := get_tree().get_first_node_in_group("Player")
	var ponto := get_tree().get_root().find_child("PontoDaQuadra", true, false)
	if player == null or not player is Node3D or ponto == null or not ponto is Node3D:
		return
	if player.global_position.distance_to(ponto.global_position) <= DISTANCIA_DEFESA:
		_t_defesa += delta
		if _t_defesa >= TEMPO_DEFESA:
			_repelir()
	else:
		_t_defesa = 0.0

func _repelir() -> void:
	assalto_ativo = false
	tempo_restante = 0.0
	_t_defesa = 0.0
	_cooldown = COOLDOWN_ASSALTO
	# Fatia 120 (Trave do Portao): com a trave, a repelida tira mais pressao.
	DaMare.pressao = maxf(DaMare.pressao - pressao_apos_defesa(), 0.0)
	_toast("Os gatos correram! O ponto e do Smoke Way.\nPressao da Da Mare caiu.")

func _encerrar() -> void:
	assalto_ativo = false
	tempo_restante = 0.0
	_t_defesa = 0.0
	_cooldown = COOLDOWN_ASSALTO
	_toast("Da Mare levou o movimento dessa vez...\nA venda do ponto volta quando a poeira baixar.")

func _toast(texto: String) -> void:
	var aviso := Label.new()
	aviso.text = texto
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	aviso.add_theme_font_size_override("font_size", 26)
	aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	aviso.offset_top = 90.0
	aviso.offset_bottom = 190.0
	aviso.offset_left = -420.0
	aviso.offset_right = 420.0
	var hud := CanvasLayer.new()
	hud.layer = 60
	hud.add_child(aviso)
	get_tree().current_scene.add_child(hud)
	var timer := get_tree().create_timer(4.5)
	timer.timeout.connect(hud.queue_free)
