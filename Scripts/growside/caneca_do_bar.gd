class_name CanecaDoBar
extends RefCounted

## Fatia 1703: a caneca do bar tinha o nome do fregues gravado no cabo e o dono da caneca do bar tinha a mesa garantida e cada visita rendia prata

const PRECO_caneca := 3958
const GORJETA_caneca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caneca)
	comprada = true

static func gorjeta_caneca() -> int:
	return GORJETA_caneca if comprada else 0
