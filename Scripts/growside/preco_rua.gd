extends Node
class_name PrecoDaRua

## Radinho do Precinho: a rua tem memoria de precos. Vender demais em
## pouco tempo satura a demanda e o precinho cai; dar um tempo, deixar
## a boca respirar, e o precinho volta. Quem sabe ler a rua vende caro
## na hora certa e nao despeja o estoque de qualquer jeito.

const SATURACAO_POR_VENDA := 0.05
const DEMANDA_MINIMA := 0.5
const DEMANDA_CHEIA := 1.0
const SEGUNDOS_DE_RESPIRO := 20.0
const RECUPERO_POR_RESPIRO := 0.02

static var demanda := DEMANDA_CHEIA

var _tick := 0.0

static func fator_preco() -> float:
	return DEMANDA_MINIMA + (DEMANDA_CHEIA - DEMANDA_MINIMA) * demanda

static func vendeu() -> void:
	demanda = maxf(demanda - CamisetaDoSet.saturacao_por_venda(), 0.0) # Fatia 142: a camiseta do set segura a saturação

func _process(delta: float) -> void:
	_tick += delta
	if _tick < IsqueiroDaEsquina.segundos_de_respiro(): # Fatia 146: o isqueiro encurta o respiro
		return
	_tick = 0.0
	if demanda < DEMANDA_CHEIA:
		# Fatia 136 (Radinho da Boca): com o radinho, a demanda volta mais rapido.
		demanda = minf(demanda + RadinhoDaBoca.recupero(), DEMANDA_CHEIA)
