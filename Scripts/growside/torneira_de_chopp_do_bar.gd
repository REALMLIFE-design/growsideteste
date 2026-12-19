class_name TorneiraDeChoppDoBar
extends RefCounted

## Fatia 1533: a torneira de chopp do bar corria o colarinho da rodada e a visita que cantava o brinde esperava a espuma assentar e cada visita rendia prata

const PRECO_torneirachopp := 3448
const GORJETA_torneirachopp := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_torneirachopp)
	comprada = true

static func gorjeta_torneirachopp() -> int:
	return GORJETA_torneirachopp if comprada else 0
