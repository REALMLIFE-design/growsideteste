class_name CovaDaCebolaRoxaDoQuintal
extends RefCounted

## Fatia 3001: a cova da cebola roxa do quintal coloria a salada da festa e a visita que colheu a cebola roxa da cova levou o vinagrete colorido do churrasco e cada visita rendia prata

const PRECO_COVACEBOLAROXA := 7852
const GORJETA_COVACEBOLAROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEBOLAROXA)
	comprada = true

static func gorjeta_covacebolaroxa() -> int:
	return GORJETA_COVACEBOLAROXA if comprada else 0
