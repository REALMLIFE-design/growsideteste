class_name PinguelaDuplaDaAdega
extends RefCounted

const PRECO_PINGUELA_DUPLA := 2305
const GORJETA_PINGUELA_DUPLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGUELA_DUPLA)
	comprada = true

static func gorjeta_pinguela_dupla() -> int:
	return GORJETA_PINGUELA_DUPLA if comprada else 0
