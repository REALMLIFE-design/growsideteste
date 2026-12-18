class_name RedinhaDePescarDoQuintal
extends RefCounted

## Fatia 2226: a redinha de pescar do quintal esperou o domingo no varal e cada visita rendia prata

const PRECO_REDINHA := 5527
const GORJETA_REDINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDINHA)
	comprada = true

static func gorjeta_redinha() -> int:
	return GORJETA_REDINHA if comprada else 0
