class_name CavaloDePauDoChefao
extends RefCounted

const PRECO_CAVALO_DE_PAU := 1924
const GORJETA_CAVALO_DE_PAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVALO_DE_PAU)
	comprada = true

static func gorjeta_cavalo_de_pau() -> int:
	return GORJETA_CAVALO_DE_PAU if comprada else 0
