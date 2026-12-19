class_name PassadeiraDoPonto
extends RefCounted

## Fatia 3649: Passadeira do Ponto, A passadeira do ponto de venda guideava o passageiro no piso da plataforma..

const PRECO_FAIXA := 9312
const GORJETA_FAIXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA)
	comprada = true

static func gorjeta_faixa() -> int:
	return GORJETA_FAIXA if comprada else 0
