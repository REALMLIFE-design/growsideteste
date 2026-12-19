class_name TampeDeBaralhoDoBar
extends RefCounted

## Fatia 1988: o tampe de baralho do bar estalava na mesa do canto com a caixa gasta de sempre e a dupla que jogou no tampe de baralho do bar levou a madrugada no truque e cada visita rendia prata

const PRECO_TAMPEBARALHO := 4813
const GORJETA_TAMPEBARALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPEBARALHO)
	comprada = true

static func gorjeta_tampebaralho() -> int:
	return GORJETA_TAMPEBARALHO if comprada else 0
