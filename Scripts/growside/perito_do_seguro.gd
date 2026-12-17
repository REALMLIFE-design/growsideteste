class_name PeritoDoSeguro
extends RefCounted

const PRECO_PERITO := 2215
const GORJETA_PERITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PERITO)
	comprada = true

static func gorjeta_perito() -> int:
	return GORJETA_PERITO if comprada else 0
