class_name PrateleiraDeMolhoDaAdega
extends RefCounted

## Fatia 2165: a prateleira de molho da adega enfileirava o vidro do tempero no armário de sempre e cada visita rendia prata

const PRECO_PRATMOLHO := 5344
const GORJETA_PRATMOLHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATMOLHO)
	comprada = true

static func gorjeta_pratmolho() -> int:
	return GORJETA_PRATMOLHO if comprada else 0
