class_name VitrolaDoPonto
extends RefCounted

## Fatia 1692: a vitrola do ponto tocava o disco da tarde na vitrine da loja e a visita que parava pra ouvir a vitrola do ponto ficava mais tempo na compra e cada visita rendia prata

const PRECO_vitrola := 3925
const GORJETA_vitrola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitrola)
	comprada = true

static func gorjeta_vitrola() -> int:
	return GORJETA_vitrola if comprada else 0
