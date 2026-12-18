class_name MuralDeDesenhoDaEsquina
extends RefCounted

## Fatia 1374: o mural de desenho na parede da esquina reunia o giz da meninada e a visita que desenhava um sol no mural virava recordação da vila e cada visita rendia prata

const PRECO_MURAL := 2971
const GORJETA_MURAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL)
	comprada = true

static func gorjeta_mural() -> int:
	return GORJETA_MURAL if comprada else 0
