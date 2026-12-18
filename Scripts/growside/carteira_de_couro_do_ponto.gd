class_name CarteiraDeCouroDoPonto
extends RefCounted

## Fatia 2387: Carteira de couro surrada no ponto e cada visita rendia prata

const PRECO_carteira := 6010
const GORJETA_carteira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_carteira)
	comprada = true

static func gorjeta_carteira() -> int:
	return GORJETA_carteira if comprada else 0
