class_name BancoDeCipóDoQuintal
extends RefCounted

## Fatia 1371: o banco de cipó trançado na sombra do quintal era o trono do avô e a visita que sentava nele ouvia a história da fundação da vila do começo e cada visita rendia prata

const PRECO_BANCOCIPO := 2962
const GORJETA_BANCOCIPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOCIPO)
	comprada = true

static func gorjeta_bancocipo() -> int:
	return GORJETA_BANCOCIPO if comprada else 0
