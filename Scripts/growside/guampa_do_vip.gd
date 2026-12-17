class_name GuampaDoVip
extends RefCounted

const PRECO_GUAMPA := 1837
const GORJETA_GUAMPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUAMPA)
	comprada = true

static func gorjeta_guampa() -> int:
	return GORJETA_GUAMPA if comprada else 0
