class_name XicaraDeCafeDoBar
extends RefCounted

## Fatia 2883: a xicara de cafe do bar de louza branca servia o cafezinho da conta no fim da prosa e a visita que recebia a xicara de cafe do bar sabia que a conta era por conta da casa e cada visita rendia prata

const PRECO_XICARACAFE := 7498
const GORJETA_XICARACAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XICARACAFE)
	comprada = true

static func gorjeta_xicaracafe() -> int:
	return GORJETA_XICARACAFE if comprada else 0
