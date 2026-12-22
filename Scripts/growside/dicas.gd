extends Node
class_name DicasDaQuebrada

## As Dicas da Quebrada: ensinar jogando, sem tela de tutorial. A cada
## 5 segundos o jogo olha a situacao real e, na primeira vez que cada
## situacao acontece, solta uma dica curta no canto. Cada dica aparece
## uma unica vez na vida do save — quem ja sabe, nao ouve de novo.

const INTERVALO_CHECAGEM := 5.0

const DICAS := {
	"quintal": "O backyard atras do trailer e o comeco de tudo. Chega perto e ESCAVA.",
	"plantar": "Com semente no bolso: planta, rega 3x e espera. A brisa nasce do cuidado.",
	"esquina": "Brisa no bolso e carteira vazia? Vai na esquina e OFERTA pro cliente.",
	"ponto": "Com grana no bolso e vendas na rua, funda o teu PONTO por R$300.",
	"calor": "O CALOR ta subindo. Vende com calma ou some da esquina um pouco.",
	"equipe": "Teu ponto movimento: chegou a ficha da gangue. Contrata quem faz falta.",
}

static var vistas := {}

var _tick := 0.0

func _process(delta: float) -> void:
	_tick += delta
	if _tick < INTERVALO_CHECAGEM:
		return
	_tick = 0.0
	_checar()

func _checar() -> void:
	if not vistas.get("quintal", false) and Grana.brisa <= 0 and Clientela.total_vendas == 0 and Grana.sementes == 0:
		_mostrar("quintal")
	elif not vistas.get("plantar", false) and Grana.brisa <= 0 and Grana.sementes > 0:
		_mostrar("plantar")
	elif not vistas.get("esquina", false) and Grana.brisa > 0 and Clientela.total_vendas == 0:
		_mostrar("esquina")
	elif not vistas.get("ponto", false) and Clientela.vendas_na_rua >= 3 and not PontoFumeway.fundou_algum:
		_mostrar("ponto")
	elif not vistas.get("calor", false) and Calor.nivel >= 30.0:
		_mostrar("calor")
	elif not vistas.get("equipe", false) and PontoFumeway.fundou_algum and Gangue.contratados.is_empty():
		_mostrar("equipe")

func _mostrar(chave: String) -> void:
	vistas[chave] = true
	var aviso := Label.new()
	aviso.text = "%s" % DICAS[chave]
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	aviso.add_theme_font_size_override("font_size", 24)
	aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	aviso.offset_top = 200.0
	aviso.offset_bottom = 260.0
	aviso.offset_left = -380.0
	aviso.offset_right = 380.0
	var hud := CanvasLayer.new()
	hud.layer = 50
	hud.add_child(aviso)
	get_tree().current_scene.add_child(hud)
	var timer := get_tree().create_timer(6.0)
	timer.timeout.connect(hud.queue_free)
