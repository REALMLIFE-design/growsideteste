class_name ColherDoCaldoDoBar
extends RefCounted

## Fatia 2968: a colher do caldo do bar de cabo de madeira era a colher grande da panela da casa e a visita que provou pela colher do caldo antes do prato virou juiz do tempero e cada visita rendia prata

const PRECO_COLHERCALDO := 7753
const GORJETA_COLHERCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERCALDO)
	comprada = true

static func gorjeta_colhercaldo() -> int:
	return GORJETA_COLHERCALDO if comprada else 0
