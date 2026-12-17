class_name PalhaDeMilhoDaAdega
extends RefCounted

const PRECO_PALHA_DE_MILHO := 2416
const GORJETA_PALHA_DE_MILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHA_DE_MILHO)
	comprada = true

static func gorjeta_adega() -> int:
	return GORJETA_PALHA_DE_MILHO if comprada else 0
