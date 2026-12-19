class_name CopoDoDoseDoBar
extends RefCounted

## Fatia 2803: o copo da dose do bar marcava a medida do dedo marcado no vidro e a visita que pedia a dose no copo marcado recebia a medida certa do dono do bar e cada visita rendia prata

const PRECO_COPODOSE := 7258
const GORJETA_COPODOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPODOSE)
	comprada = true

static func gorjeta_copodose() -> int:
	return GORJETA_COPODOSE if comprada else 0
