class_name CofreDeMadeiraDoPonto
extends RefCounted

## Fatia 2177: o cofre de madeira do ponto guardava a prata do dia no canto de sempre e cada visita rendia prata

const PRECO_COFREMADEIRA := 5380
const GORJETA_COFREMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COFREMADEIRA)
	comprada = true

static func gorjeta_cofremadeira() -> int:
	return GORJETA_COFREMADEIRA if comprada else 0
