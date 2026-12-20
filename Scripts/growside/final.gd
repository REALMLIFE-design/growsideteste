extends CanvasLayer
class_name FinalDaBrisa

## O Fim da Brisa: marcos de longo prazo e o encerramento supremo.
## Cada marco alcancado vira registro permanente no save (a base pra
## conquistas). Quando a cidade inteira e sabidamente da faccao do
## Levi D Scott, a tela final abre com o resumo da jornada e a escolha
## que define o tipo de chefao que ele decidiu ser.

const INTERVALO_CHECAGEM := 5.0
const GRANA_PARA_RICO := 5000
const ENTREGAS_PARA_ENTREGADOR := 10

const MARCOS := {
	"equipe_completa": "EQUIPE COMPLETA — Pilao, Vidraceira, Seu Dino e Dona Vera juntos.",
	"rico": "GRANA ENGORDANDO — R$ %d limpos na carteira.",
	"entregador": "BRACO DIREITO DO CHEFE — %d entregas da Smokeway.",
	"temporada_3": "SEGUROU A BRISA — chegou na Temporada 3.",
	"cidade_dele": "A CIDADE E DELE — respeito no teto com o Comendador.",
}

const FINAIS := {
	"final_leal": "SEGUIU NO COMANDO — governou junto com o Comendador, mas acabou preso pela polícia.",
	"final_proprio": "REI DA PROPRIA BRISA — assumiu a cidade no nome dele, mas acabou preso pela polícia.",
}

static var finais := {}
static var inicio_cadeia := false

var _tick := 0.0
var _tela_aberta := false
var _caixa: VBoxContainer

func _ready() -> void:
	layer = 70
	_montar_tela()

func _montar_tela() -> void:
	_caixa = VBoxContainer.new()
	_caixa.set_anchors_preset(Control.PRESET_FULL_RECT)
	_caixa.visible = false
	add_child(_caixa)

func _process(delta: float) -> void:
	_tick += delta
	if _tick < INTERVALO_CHECAGEM:
		return
	_tick = 0.0
	if _tela_aberta:
		return
	_checar_marcos()
	if Comendador.cidade_sabidamente_dele:
		_abrir_final()

func _checar_marcos() -> void:
	var novidades: Array[String] = []
	if not finais.get("equipe_completa", false) and Gangue.contratados.size() >= Gangue.ORDEM.size():
		finais["equipe_completa"] = true
		novidades.append(MARCOS["equipe_completa"])
	if not finais.get("rico", false) and Grana.grana >= GRANA_PARA_RICO:
		finais["rico"] = true
		novidades.append(MARCOS["rico"] % GRANA_PARA_RICO)
	if not finais.get("entregador", false) and Smokeway.entregas_feitas >= ENTREGAS_PARA_ENTREGADOR:
		finais["entregador"] = true
		novidades.append(MARCOS["entregador"] % ENTREGAS_PARA_ENTREGADOR)
	if not finais.get("temporada_3", false) and Temporadas.numero >= 3:
		finais["temporada_3"] = true
		novidades.append(MARCOS["temporada_3"])
	if not finais.get("cidade_dele", false) and Comendador.cidade_sabidamente_dele:
		finais["cidade_dele"] = true
		novidades.append(MARCOS["cidade_dele"])
	for texto in novidades:
		_toast(texto)

func _toast(texto: String) -> void:
	var aviso := Label.new()
	aviso.text = "MARCO: %s" % texto
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.add_theme_font_size_override("font_size", 26)
	aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	aviso.offset_top = 130.0
	aviso.offset_bottom = 210.0
	aviso.offset_left = -420.0
	aviso.offset_right = 420.0
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(aviso)
	var timer := get_tree().create_timer(5.0)
	timer.timeout.connect(aviso.queue_free)

func _abrir_final() -> void:
	_tela_aberta = true
	for filho in _caixa.get_children():
		filho.queue_free()
	var capa := ColorRect.new()
	capa.color = Color(0.02, 0.01, 0.04, 0.94)
	capa.set_anchors_preset(Control.PRESET_FULL_RECT)
	_caixa.add_child(capa)

	var conteudo := VBoxContainer.new()
	conteudo.set_anchors_preset(Control.PRESET_CENTER)
	conteudo.offset_left = -420.0
	conteudo.offset_right = 420.0
	conteudo.offset_top = -320.0
	conteudo.offset_bottom = 320.0
	capa.add_child(conteudo)

	var titulo := Label.new()
	titulo.text = "A CIDADE E DO SMOKE WAY"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 40)
	conteudo.add_child(titulo)

	var resumo := Label.new()
	resumo.text = "Temporadas vividas: %d\nVendas na rua: %d\nEntregas Smokeway: %d\nRespeito com o Comendador: %d\nEquipe: %s\nGrana: %s\n\nDo quintal de um trailer pra dono da cidade.\nComo que o Levi D Scott fecha essa historia?" % [
		Temporadas.numero, Clientela.total_vendas, Smokeway.entregas_feitas,
		Comendador.respeito, Gangue.equipe_texto(), Grana.formatar()]
	resumo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	resumo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	resumo.add_theme_font_size_override("font_size", 22)
	conteudo.add_child(resumo)

	var leal := Button.new()
	leal.text = "SEGUIR NO COMANDO (com o Comendador)"
	leal.pressed.connect(_fechar.bind("final_leal"))
	conteudo.add_child(leal)

	var proprio := Button.new()
	proprio.text = "REI DA PROPRIA BRISA (no nome dele)"
	proprio.pressed.connect(_fechar.bind("final_proprio"))
	conteudo.add_child(proprio)

	_caixa.visible = true

func _fechar(final: String) -> void:
	finais[final] = true
	inicio_cadeia = true
	_tela_aberta = false
	_caixa.visible = false
