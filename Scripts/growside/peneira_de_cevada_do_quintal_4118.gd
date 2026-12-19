class_name PeneiraDeCevadaDoQuintalLote4118
extends RefCounted

## Fatia 4118: Peneira de Cevada do Quintal, O peneira de cevada do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_CEVADA_DO_QUINTAL := 9781
const GORJETA_PENEIRA_DE_CEVADA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_CEVADA_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_cevada_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_CEVADA_DO_QUINTAL if comprada else 0
