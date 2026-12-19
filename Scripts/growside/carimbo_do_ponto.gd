class_name CarimboDoPonto
extends RefCounted

## Fatia 3612: Carimbo do Ponto, O carimbo do ponto de venda carimbava o bilhete do passageiro na hora..

const PRECO_CARIMBO := 9275
const GORJETA_CARIMBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARIMBO)
	comprada = true

static func gorjeta_carimbo() -> int:
	return GORJETA_CARIMBO if comprada else 0
