class_name PéDeJacaDoQuintal
extends RefCounted

## Fatia 1651: o pé de jaca do quintal derrubava o fruto gigante da sombra do muro e a visita que ouvia a jaca cair corria pro doce da sobremesa e cada visita rendia prata

const PRECO_jaca := 3802
const GORJETA_jaca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jaca)
	comprada = true

static func gorjeta_jaca() -> int:
	return GORJETA_jaca if comprada else 0
