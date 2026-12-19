class_name CarrinhoDeMalaDoPonto
extends RefCounted

## Fatia 3669: Carrinho de Mala do Ponto, O carrinho de mala do ponto de venda transportava a bagagem do passageiro..

const PRECO_MALA := 9332
const GORJETA_MALA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MALA)
	comprada = true

static func gorjeta_mala() -> int:
	return GORJETA_MALA if comprada else 0
