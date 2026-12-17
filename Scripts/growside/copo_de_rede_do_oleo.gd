class_name CopoDeRedeDoOleo
extends RefCounted

const PRECO_COPO_DE_REDE := 2500
const GORJETA_COPO_DE_REDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPO_DE_REDE)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_COPO_DE_REDE if comprada else 0
