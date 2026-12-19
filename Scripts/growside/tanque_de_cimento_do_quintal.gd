class_name TanqueDeCimentoDoQuintal
extends RefCounted

## Fatia 2341: tanque de cimento lavava a roupa da semana e cada visita rendia prata

const PRECO_TANCIMENTO := 5872
const GORJETA_TANCIMENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TANCIMENTO)
	comprada = true

static func gorjeta_tascimento() -> int:
	return GORJETA_TANCIMENTO if comprada else 0
