class_name CinzeiroDePrataDoVip
extends RefCounted

const PRECO_CINZEIRO_DE_PRATA := 2251
const GORJETA_CINZEIRO_DE_PRATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO_DE_PRATA)
	comprada = true

static func gorjeta_cinzeiro_de_prata() -> int:
	return GORJETA_CINZEIRO_DE_PRATA if comprada else 0
