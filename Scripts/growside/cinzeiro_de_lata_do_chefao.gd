class_name CinzeiroDeLataDoChefao
extends RefCounted

const PRECO_CINZEIRO_DE_LATA := 2368
const GORJETA_CINZEIRO_DE_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO_DE_LATA)
	comprada = true

static func gorjeta_cinzeiro_de_lata() -> int:
	return GORJETA_CINZEIRO_DE_LATA if comprada else 0
