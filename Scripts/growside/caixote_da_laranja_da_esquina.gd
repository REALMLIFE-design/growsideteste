class_name CaixoteDaLaranjaDaEsquina
extends RefCounted

## Fatia 3039: o caixote da laranja da esquina de ripa solta virou banca no meio da calçada e a visita que ajeitou o caixote da laranja montou a vitrine da manha inteira e cada visita rendia prata

const PRECO_CAIXOTELARANJA := 7966
const GORJETA_CAIXOTELARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTELARANJA)
	comprada = true

static func gorjeta_caixotelaranja() -> int:
	return GORJETA_CAIXOTELARANJA if comprada else 0
