class_name PalhaDePalmeiraDoPonto
extends RefCounted

const PRECO_PALHA_DE_PALMEIRA := 2521
const GORJETA_PALHA_DE_PALMEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHA_DE_PALMEIRA)
	comprada = true

static func gorjeta_ponto() -> int:
	return GORJETA_PALHA_DE_PALMEIRA if comprada else 0
