class_name CadeiraDePausaDoVip
extends RefCounted

const PRECO_CADEIRA_DE_PAUSA := 2032
const GORJETA_CADEIRA_DE_PAUSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRA_DE_PAUSA)
	comprada = true

static func gorjeta_cadeira_de_pausa() -> int:
	return GORJETA_CADEIRA_DE_PAUSA if comprada else 0
