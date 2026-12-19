class_name XerezDaCasaDoBar
extends RefCounted

## Fatia 1898: o xerez da casa do bar ficava na garrafa de vidro escuro da prateleira alta e o fregues que pedia o xerez da casa do bar brindava no copo pequeno da dose da casa e cada visita rendia prata

const PRECO_xerez := 4543
const GORJETA_xerez := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_xerez)
	comprada = true

static func gorjeta_xerez() -> int:
	return GORJETA_xerez if comprada else 0
