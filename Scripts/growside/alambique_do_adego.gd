class_name AlambiqueDoAdego
extends RefCounted

## Fatia 2725: o alambique do adegão destila a cachaça da roça e a visita que prova o pinga do alambique fica para a tiração do dia e cada visita rendia prata

const PRECO_ALAMBIQUE := 7024
const GORJETA_ALAMBIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALAMBIQUE)
	comprada = true

static func gorjeta_alambique() -> int:
	return GORJETA_ALAMBIQUE if comprada else 0
