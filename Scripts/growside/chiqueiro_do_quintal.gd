class_name ChiqueiroDoQuintal
extends RefCounted

## Fatia 1331: o chiqueiro de madeira no fundo do quintal criava o porquinho da festa junina e a visita que ajudava a dar trato ganhava a linguiça da primeira e cada visita rendia prata

const PRECO_CHIQUEIRO := 2842
const GORJETA_CHIQUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIQUEIRO)
	comprada = true

static func gorjeta_chiqueiro() -> int:
	return GORJETA_CHIQUEIRO if comprada else 0
