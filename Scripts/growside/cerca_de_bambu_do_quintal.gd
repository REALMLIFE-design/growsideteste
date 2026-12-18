class_name CercaDeBambuDoQuintal
extends RefCounted

## Fatia 2071: a cerca de bambu do quintal desenhou o limite do terreiro com o bambu claro de sempre e a visita que encostou na cerca de bambu do quintal e cada visita rendia prata

const PRECO_CEBAMBU := 5062
const GORJETA_CEBAMBU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEBAMBU)
	comprada = true

static func gorjeta_cebambu() -> int:
	return GORJETA_CEBAMBU if comprada else 0
