class_name TapeteDeRetalhosDoQuintal
extends RefCounted

## Fatia 2481: O tapete de retalhos tecido no quintal com sobra de vestido de festa, que cada pedaco lembra uma historia da familia.

const PRECO_tapretalhos := 6292
const GORJETA_tapretalhos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tapretalhos)
	comprada = true

static func gorjeta_tapretalhos() -> int:
	return GORJETA_tapretalhos if comprada else 0
