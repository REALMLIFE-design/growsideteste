class_name PneuDaAdega
extends RefCounted

## Fatia 2710: o pneu velho na porta da adega segurava o batente do vento e a visita que entrava dando o bom dia ja entrava no papo e cada visita rendia prata

const PRECO_PNEU := 6979
const GORJETA_PNEU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PNEU)
	comprada = true

static func gorjeta_pneu() -> int:
	return GORJETA_PNEU if comprada else 0
