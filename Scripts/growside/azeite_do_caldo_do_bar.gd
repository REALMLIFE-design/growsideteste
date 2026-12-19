class_name AzeiteDoCaldoDoBar
extends RefCounted

## Fatia 3338: Fio de azeite por cima do caldo do bar, brilho dourado que fecha o prato com chave de ouro.

const PRECO_AZEITECALDO := 8863
const GORJETA_AZEITECALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AZEITECALDO)
	comprada = true

static func gorjeta_azeitecaldo() -> int:
	return GORJETA_AZEITECALDO if comprada else 0
