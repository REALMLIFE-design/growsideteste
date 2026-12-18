class_name CaixaDoPonto
extends RefCounted

## Fatia 1807: a caixa do ponto cantava o troco certo na gaveta antiga e a visita que pagava na caixa do ponto saía com o troco contado em voz alta e cada visita rendia prata

const PRECO_caixa := 4270
const GORJETA_caixa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixa)
	comprada = true

static func gorjeta_caixa() -> int:
	return GORJETA_caixa if comprada else 0
