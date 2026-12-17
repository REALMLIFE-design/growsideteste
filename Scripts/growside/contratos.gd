extends Node
class_name ContratosDoChefao

## Contratos do Chefao: em cima das encomendas do Comendador Baiao, um
## sistema de contratos rotativos com prazo. Quando a alianca com o
## Comendador fecha, ele abre a lista de contratos: 3 disponiveis, cada
## um com objetivo real medido no jogo (vender brisa, lavar grana,
## rodar cartao) e prazo em minutos. Completou dentro do prazo, paga
## gordo e sobe o respeito. Deixou passar, o contrato some e outro vem.

const MAX_CONTRATOS_ATIVOS := 3
const PRAZO_SEGUNDOS := 300.0
const PAGAMENTO_BASE := 150
const PAGAMENTO_POR_NIVEL_RESPEITO := 50
const RESPEITO_POR_CONTRATO := 1
const INTERVALO_NOVO_CONTRATO := 45.0

const TIPOS := ["venda", "cartao", "lavagem"]

static var ativos := {}
static var contratados := 0

var _tick_novo := 0.0

static func pagamento(tipo: String) -> int:
	var base := PAGAMENTO_BASE
	if tipo == "cartao":
		base += 50
	elif tipo == "lavagem":
		base += 100
	return base + Comendador.respeito * PAGAMENTO_POR_NIVEL_RESPEITO

static func abrir_contrato(tipo: String, objetivo: int) -> String:
	if ativos.size() >= MAX_CONTRATOS_ATIVOS:
		return ""
	var id := "c%d" % (contratados + 1)
	ativos[id] = {
		"tipo": tipo,
		"objetivo": objetivo,
		"progresso": 0,
		"fim": Time.get_ticks_msec() + int(PRAZO_SEGUNDOS * 1000.0),
	}
	return id

static func registrar_progresso(tipo: String, quantidade: int) -> void:
	for id in ativos.keys():
		if ativos[id]["tipo"] == tipo:
			ativos[id]["progresso"] += quantidade

static func vencidos() -> Array:
	var vencidos := []
	var agora := Time.get_ticks_msec()
	for id in ativos.keys():
		if agora >= int(ativos[id]["fim"]):
			vencidos.append(id)
	return vencidos

static func completou(id: String) -> bool:
	return id in ativos and ativos[id]["progresso"] >= ativos[id]["objetivo"]

static func cumprir(id: String) -> int:
	if not completou(id):
		return -1
	var contrato: Dictionary = ativos[id]
	var pagamento_final := pagamento(contrato["tipo"])
	Grana.adicionar(pagamento_final)
	# Fatia 249 (Carimbo do Chefão): folga no relógio rende bonificação.
	Grana.adicionar(CarimboDoChefao.bonificacao(float(contrato["fim"]) - Time.get_ticks_msec() > PRAZO_SEGUNDOS * 500.0))
	Grana.adicionar(ApertoDeMao.gorjeta()) # Fatia 259: selo do Comendador paga gorjeta na aliança
	Grana.adicionar(GavetaDoChefe.gratidao()) # Fatia 281: a gaveta arrumada rende a gratidão do chefe
	Grana.adicionar(CanetaDoChefao.bonus()) # Fatia 290: a caneta dourada rende o bônus da assinatura
	Grana.adicionar(PastaDoAcordo.peso_do_papel()) # Fatia 388: a pasta de couro rende a gorjeta do acordo fechado
	Grana.adicionar(PulseiraDoChefao.cortesia_couro()) # Fatia 393: a pulseira de couro rende a cortesia do presente
	Grana.adicionar(SeloDoAcordo.gorjeta_selo()) # Fatia 412: o selo de cera rende a gorjeta do acordo lacrado
	Grana.adicionar(LençoDoEncontro.gorjeta_lenco()) # Fatia 433: o lenço de seda rende a gorjeta do cheiro bom do aperto
	Grana.adicionar(PomadaDoAperto.gorjeta_pomada()) # Fatia 446: a pomada de mentol rende a gorjeta da mão fria
	Grana.adicionar(CarbonoDoAcordo.gorjeta_carbono()) # Fatia 473: o carbono do acordo rende a gorjeta da cópia certinha
	Grana.adicionar(CarimboDaFirma.gorjeta_carimbo()) # Fatia 499: o carimbo da firma rende a gorjeta do papel oficial
	Grana.adicionar(LupaDaClausula.gorjeta_lupa()) # Fatia 525: a lupa rende a gorjeta da letra pequena decifrada
	Grana.adicionar(GrampeadorDaMesa.gorjeta_grampeador()) # Fatia 538: o grampeador rende a gorjeta da papelada grampeada
	Grana.adicionar(EtiqueteiraDosContratos.gorjeta_etiqueteira()) # Fatia 551: a etiqueteira rende a gorjeta do papel que ninguem troca de mao
	Comendador.respeito = mini(Comendador.respeito + RESPEITO_POR_CONTRATO, Comendador.RESPEITO_MAXIMO)
	contratados += 1
	ativos.erase(id)
	return pagamento_final

static func descartar(id: String) -> void:
	ativos.erase(id)

func _process(delta: float) -> void:
	if not Comendador.alianca:
		return
	for id in vencidos():
		descartar(id)
	_tick_novo += delta
	if _tick_novo < INTERVALO_NOVO_CONTRATO:
		return
	_tick_novo = 0.0
	if ativos.size() >= MAX_CONTRATOS_ATIVOS:
		return
	var tipo: String = TIPOS[contratados % TIPOS.size()]
	match tipo:
		"venda":
			abrir_contrato("venda", 3 + contratados % 3)
		"cartao":
			abrir_contrato("cartao", 2 + contratados % 2)
		"lavagem":
			abrir_contrato("lavagem", 1)
