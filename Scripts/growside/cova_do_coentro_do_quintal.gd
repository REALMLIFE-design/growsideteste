class_name CovaDoCoentroDoQuintal
extends RefCounted

## Fatia 2851: a cova do coentro do quintal semeava miudinho na terra peneirada e a visita que cortava o punhado do coentro levava o verde pro arroz do almoço e cada visita rendia prata

const PRECO_COVACOENTRO := 7402
const GORJETA_COVACOENTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOENTRO)
	comprada = true

static func gorjeta_covacoentro() -> int:
	return GORJETA_COVACOENTRO if comprada else 0
