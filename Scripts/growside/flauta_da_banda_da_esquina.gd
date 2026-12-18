class_name FlautaDaBandaDaEsquina
extends RefCounted

## Fatia 1949: a flauta da banda da esquina ensaiava o dobrado no banco da praça da tarde e a molecada que ouvia a flauta da banda da esquina assobiava a mesma marcha no caminho e cada visita rendia prata

const PRECO_flautabanda := 4696
const GORJETA_flautabanda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_flautabanda)
	comprada = true

static func gorjeta_flautabanda() -> int:
	return GORJETA_flautabanda if comprada else 0
