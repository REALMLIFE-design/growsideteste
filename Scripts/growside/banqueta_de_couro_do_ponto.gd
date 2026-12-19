class_name BanquetaDeCouroDoPonto
extends RefCounted

## Fatia 3584: Banqueta de Couro do Ponto, A banqueta de couro do ponto de venda esperava o passageiro com o lugar sempre quentinho..

const PRECO_ASSENTO := 9247
const GORJETA_ASSENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASSENTO)
	comprada = true

static func gorjeta_assento() -> int:
	return GORJETA_ASSENTO if comprada else 0
