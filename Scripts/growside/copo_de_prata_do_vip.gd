class_name CopoDePrataDoVip
extends RefCounted

const PRECO_COPO_DE_PRATA := 2068
const GORJETA_COPO_DE_PRATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPO_DE_PRATA)
	comprada = true

static func gorjeta_copo_de_prata() -> int:
	return GORJETA_COPO_DE_PRATA if comprada else 0
