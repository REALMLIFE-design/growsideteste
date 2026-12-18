class_name AroDaCarrocaDaEsquina
extends RefCounted

## Fatia 2804: o aro da carroca da esquina rangia na areia da ladeira e a visita que ouvia o rangido do aro da carroca sabia que o feirante chegava e cada visita rendia prata

const PRECO_ARO := 7261
const GORJETA_ARO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARO)
	comprada = true

static func gorjeta_aro() -> int:
	return GORJETA_ARO if comprada else 0
