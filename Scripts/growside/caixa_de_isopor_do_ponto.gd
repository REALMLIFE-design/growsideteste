class_name CaixaDeIsoporDoPonto
extends RefCounted

## Fatia 1612: a caixa de isopor do ponto guardava o gelo do peixe da madrugada e a visita que comprava da caixa garantia o almoço de domingo e cada visita rendia prata

const PRECO_isopor := 3685
const GORJETA_isopor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_isopor)
	comprada = true

static func gorjeta_isopor() -> int:
	return GORJETA_isopor if comprada else 0
