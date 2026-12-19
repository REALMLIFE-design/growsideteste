class_name CovaDaCenouraDoQuintal
extends RefCounted

## Fatia 2836: a cova da cenoura do quintal se semeava na terra fofa do inverno e a visita que puxava a cenoura da cova levava o buquê de folhas pro tempero da sopa e cada visita rendia prata

const PRECO_COVACENOURA := 7357
const GORJETA_COVACENOURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACENOURA)
	comprada = true

static func gorjeta_covacenoura() -> int:
	return GORJETA_COVACENOURA if comprada else 0
