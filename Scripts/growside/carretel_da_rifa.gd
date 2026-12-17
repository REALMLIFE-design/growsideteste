class_name CarretelDaRifa
extends RefCounted

const PRECO_CARRETEL := 1726
const GORJETA_CARRETEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRETEL)
	comprada = true

static func gorjeta_carretel() -> int:
	return GORJETA_CARRETEL if comprada else 0
