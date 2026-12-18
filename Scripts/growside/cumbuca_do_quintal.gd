class_name CumbucaDoQuintal
extends RefCounted

## Fatia 2676: a cumbuca do quintal de cocho do vizinho, virou pote de mudas e de moedas trocadas

const PRECO_CUMBUCA := 6877
const GORJETA_CUMBUCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCA)
	comprada = true

static func gorjeta_cumbuca() -> int:
	return GORJETA_CUMBUCA if comprada else 0
