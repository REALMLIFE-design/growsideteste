class_name AtendenteDoSeguro
extends RefCounted

const PRECO_ATENDENTE := 2245
const GORJETA_ATENDENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ATENDENTE)
	comprada = true

static func gorjeta_atendente() -> int:
	return GORJETA_ATENDENTE if comprada else 0
