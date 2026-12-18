class_name CanecoDeAluminioDoBar
extends RefCounted

## Fatia 1408: o caneco de alumínio congelado no freezer do bar estalava de frio e a visita que ouvia o estalo do caneco já pedia a gelada antes de sentar e cada visita rendia prata

const PRECO_CANECO := 3073
const GORJETA_CANECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECO)
	comprada = true

static func gorjeta_caneco() -> int:
	return GORJETA_CANECO if comprada else 0
