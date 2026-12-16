class_name EngenhoDoChefao
extends RefCounted

const PRECO_ENGENHO := 1690
const GORJETA_ENGENHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENGENHO)
	comprada = true

static func gorjeta_engenho() -> int:
	return GORJETA_ENGENHO if comprada else 0
