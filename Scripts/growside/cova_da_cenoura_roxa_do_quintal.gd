class_name CovaDaCenouraRoxaDoQuintal
extends RefCounted

## Fatia 3011: a cova da cenoura roxa do quintal soltou a raiz colorida na terra do canteiro e a visita que colheu a cenoura roxa da cova levou a salada colorida da festa e cada visita rendia prata

const PRECO_COVACENOURAROXA := 7882
const GORJETA_COVACENOURAROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACENOURAROXA)
	comprada = true

static func gorjeta_covacenouraroxa() -> int:
	return GORJETA_COVACENOURAROXA if comprada else 0
