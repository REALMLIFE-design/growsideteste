class_name IctericiaDoVip
extends RefCounted

const PRECO_ICTERICIA := 2320
const GORJETA_ICTERICIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ICTERICIA)
	comprada = true

static func gorjeta_ictericia() -> int:
	return GORJETA_ICTERICIA if comprada else 0
