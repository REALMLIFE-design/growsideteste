class_name CarroçaDeFeiraDaEsquina
extends RefCounted

## Fatia 1589: a carroça de feira da esquina descia o morro cheia de verdura e a visita que comprava da carroça garantia o molho do domingo e cada visita rendia prata

const PRECO_carroca := 3616
const GORJETA_carroca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_carroca)
	comprada = true

static func gorjeta_carroca() -> int:
	return GORJETA_carroca if comprada else 0
