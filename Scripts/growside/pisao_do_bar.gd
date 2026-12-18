class_name PisaoDoBar
extends RefCounted

## Fatia 2213: o pisao do bar sustentou o passo na cozinha e cada visita rendia prata

const PRECO_PISAO := 5488
const GORJETA_PISAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PISAO)
	comprada = true

static func gorjeta_pisao() -> int:
	return GORJETA_PISAO if comprada else 0
