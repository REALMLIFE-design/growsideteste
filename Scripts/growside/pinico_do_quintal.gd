class_name PinicoDoQuintal
extends RefCounted

## Fatia 2376: Pinico de porcelana no quintal e cada visita rendia prata

const PRECO_pinico := 5977
const GORJETA_pinico := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pinico)
	comprada = true

static func gorjeta_pinico() -> int:
	return GORJETA_pinico if comprada else 0
