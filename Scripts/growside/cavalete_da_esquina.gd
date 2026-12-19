class_name CavaleteDaEsquina
extends RefCounted

## Fatia 2404: Cavalete sinalizando obra na esquina e cada visita rendia prata

const PRECO_cavalete := 6061
const GORJETA_cavalete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cavalete)
	comprada = true

static func gorjeta_cavalete() -> int:
	return GORJETA_cavalete if comprada else 0
