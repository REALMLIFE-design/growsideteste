class_name LuminariaDoCaixaDoPonto
extends RefCounted

## Fatia 1972: a luminaria do caixa do ponto iluminava o caderno das contas com a luz quente do abajure e a visita que pagava na luminaria do caixa do ponto via o troco cair direito e cada visita rendia prata

const PRECO_LUMINARIACAIXA := 4765
const GORJETA_LUMINARIACAIXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUMINARIACAIXA)
	comprada = true

static func gorjeta_luminariacaixa() -> int:
	return GORJETA_LUMINARIACAIXA if comprada else 0
