class_name CopoBaixoDaAdega
extends RefCounted

const PRECO_COPO_BAIXO := 2017
const GORJETA_COPO_BAIXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPO_BAIXO)
	comprada = true

static func gorjeta_copo_baixo() -> int:
	return GORJETA_COPO_BAIXO if comprada else 0
