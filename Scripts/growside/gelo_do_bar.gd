class_name GeloDoBar
extends RefCounted

## Fatia 1663: o gelo do bar estalava no copo da dose da tarde e o fregues que pedia o gelo da casa garantia a rodada mais fria da rua e cada visita rendia prata

const PRECO_gelo := 3838
const GORJETA_gelo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gelo)
	comprada = true

static func gorjeta_gelo() -> int:
	return GORJETA_gelo if comprada else 0
