class_name BancoDoVaralDoQuintal
extends RefCounted

## Fatia 2791: o banco do varal do quintal descancava a cesta de roupa lavada e a visita que sentava no banco do varal dobrava o pano junto da dona da casa e cada visita rendia prata

const PRECO_BANCOVARAL := 7222
const GORJETA_BANCOVARAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOVARAL)
	comprada = true

static func gorjeta_bancovaral() -> int:
	return GORJETA_BANCOVARAL if comprada else 0
