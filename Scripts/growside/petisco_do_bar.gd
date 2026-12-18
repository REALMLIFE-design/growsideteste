class_name PetiscoDoBar
extends RefCounted

## Fatia 1683: o petisco do bar chegava de graça com a primeira rodada e o fregues que provava o petisco do bar ficava pra segunda e cada visita rendia prata

const PRECO_petisco := 3898
const GORJETA_petisco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_petisco)
	comprada = true

static func gorjeta_petisco() -> int:
	return GORJETA_petisco if comprada else 0
