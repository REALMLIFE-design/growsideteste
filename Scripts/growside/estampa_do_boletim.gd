class_name EstampaDoBoletim
extends RefCounted

const PRECO_ESTAMPA := 2164
const GORJETA_ESTAMPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTAMPA)
	comprada = true

static func gorjeta_estampa() -> int:
	return GORJETA_ESTAMPA if comprada else 0
