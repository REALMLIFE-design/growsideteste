class_name AventalDoPonto
extends RefCounted

## Fatia 1832: o avental do ponto amarrava o dono no balcão desde o primeiro dia e a visita que via o avental do ponto manchado sabia que a loja era antiga e cada visita rendia prata

const PRECO_avental := 4345
const GORJETA_avental := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_avental)
	comprada = true

static func gorjeta_avental() -> int:
	return GORJETA_avental if comprada else 0
