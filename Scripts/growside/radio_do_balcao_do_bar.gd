class_name RádioDoBalcãoDoBar
extends RefCounted

## Fatia 1448: o rádio de pilha no balcão do bar tocava a moda de viola e a visita que ouvia o sanfona puxava o dedo no ritmo da garrafa e cada visita rendia prata

const PRECO_radio := 3193
const GORJETA_radio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_radio)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_radio if comprada else 0
