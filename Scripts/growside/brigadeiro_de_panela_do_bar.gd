class_name BrigadeiroDePanelaDoBar
extends RefCounted

## Fatia 2328: brigadeiro de panela sumia do tacho e cada visita rendia prata

const PRECO_BRIGAPANE := 5833
const GORJETA_BRIGAPANE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BRIGAPANE)
	comprada = true

static func gorjeta_brigapane() -> int:
	return GORJETA_BRIGAPANE if comprada else 0
